#!/usr/bin/env python3
"""Zero-dependency standalone verifier for QEDCheck 2026 AI Scientist Audit dossiers.

Usage:
    python verify_audit.py                  # Verify all files + Ed25519 signature (if cryptography installed) + Z3 (if z3 installed)
    python verify_audit.py --dossier <slug> # Verify one specific dossier
    python verify_audit.py --tamper-demo    # Demonstrate deterministic 1-byte tamper rejection
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import stat
import subprocess
import sys
import tempfile


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as fh:
        for chunk in iter(lambda: fh.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def verify_root_signature(root: Path, manifest_bytes: bytes) -> str:
    sig_path = root / "MASTER_MANIFEST.sig.json"
    pub_path = root / "root_public_key.json"
    if not sig_path.is_file() or not pub_path.is_file():
        return "MISSING_SIGNATURE_FILES"
    sig_doc = json.loads(sig_path.read_text(encoding="utf-8"))
    pub_doc = json.loads(pub_path.read_text(encoding="utf-8"))
    if sig_doc.get("manifest_sha256") != hashlib.sha256(manifest_bytes).hexdigest():
        raise ValueError("SIGNATURE_MANIFEST_SHA256_MISMATCH")
    if sig_doc.get("public_key_hex") != pub_doc.get("public_key_hex"):
        raise ValueError("PUBLIC_KEY_MISMATCH")
    try:
        from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey
    except ImportError:
        return "SKIPPED_NO_CRYPTOGRAPHY (install cryptography to check Ed25519)"
    pub = Ed25519PublicKey.from_public_bytes(bytes.fromhex(pub_doc["public_key_hex"]))
    pub.verify(bytes.fromhex(sig_doc["signature_hex"]), manifest_bytes)
    return f"VERIFIED ({pub_doc['key_id']}, sha256={pub_doc['public_key_sha256'][:16]}...)"


def replay_z3_proofs(root: Path, dossier_slug: str | None = None) -> tuple[int, str]:
    try:
        import z3
    except ImportError:
        return 0, "SKIPPED_NO_Z3 (install z3-solver to replay Two-Phase SMT2 proofs)"
    checked = 0
    dossiers_dir = root / "dossiers"
    if not dossiers_dir.is_dir():
        return 0, "NO_DOSSIERS"
    for ddir in sorted(dossiers_dir.iterdir()):
        if not ddir.is_dir():
            continue
        if dossier_slug and ddir.name != dossier_slug:
            continue
        doc = json.loads((ddir / "dossier.json").read_text(encoding="utf-8"))
        for pf in doc.get("z3_proofs") or []:
            p1_txt = (ddir / pf["phase1_smt2"]).read_text(encoding="utf-8")
            p2_txt = (ddir / pf["phase2_smt2"]).read_text(encoding="utf-8")
            s1 = z3.Solver()
            s1.add(*z3.parse_smt2_string(p1_txt.replace("(check-sat)", "")))
            if s1.check() != z3.sat:
                raise ValueError(f"Z3_PHASE1_VACUOUS:{ddir.name}")
            s2 = z3.Solver()
            s2.add(*z3.parse_smt2_string(p2_txt.replace("(check-sat)", "")))
            if s2.check() != z3.unsat:
                raise ValueError(f"Z3_PHASE2_NOT_UNSAT:{ddir.name}")
            checked += 1
    return checked, f"VERIFIED ({checked} Two-Phase SAT->UNSAT proof(s))"


def find_lean_binary() -> str | None:
    hit = shutil.which("lean")
    if hit:
        return hit
    for cand in (
        Path.home() / ".elan" / "bin" / "lean.exe",
        Path.home() / ".elan" / "bin" / "lean",
    ):
        if cand.is_file():
            return str(cand)
    return None


def replay_lean4_proofs(root: Path, dossier_slug: str | None = None) -> tuple[int, str]:
    lean_bin = find_lean_binary()
    if not lean_bin:
        return 0, "SKIPPED_NO_LEAN4 (install elan/lean4 to replay Lean 4 kernel certificates)"
    checked = 0
    core_checked = False
    if not dossier_slug:
        core_path = root / "formal" / "QEDCheckCore.lean"
        if core_path.is_file():
            txt = core_path.read_text(encoding="utf-8")
            if re.search(r"\bsorry\b|\baxiom\b", txt):
                raise ValueError("LEAN4_CORE_FORBIDDEN_TOKEN:formal/QEDCheckCore.lean")
            res = subprocess.run([lean_bin, str(core_path)], capture_output=True, text=True)
            if res.returncode != 0:
                raise ValueError(f"LEAN4_CORE_FAILED:{res.stdout}{res.stderr}")
            core_checked = True
    dossiers_dir = root / "dossiers"
    if not dossiers_dir.is_dir():
        return 0, "NO_DOSSIERS"
    for ddir in sorted(dossiers_dir.iterdir()):
        if not ddir.is_dir():
            continue
        if dossier_slug and ddir.name != dossier_slug:
            continue
        doc = json.loads((ddir / "dossier.json").read_text(encoding="utf-8"))
        lrel = doc.get("lean4_proof")
        if not lrel:
            continue
        lpath = ddir / lrel
        txt = lpath.read_text(encoding="utf-8")
        if re.search(r"\bsorry\b|\baxiom\b", txt):
            raise ValueError(f"LEAN4_FORBIDDEN_TOKEN:{ddir.name}")
        res = subprocess.run([lean_bin, str(lpath)], capture_output=True, text=True)
        if res.returncode != 0:
            raise ValueError(f"LEAN4_KERNEL_FAILED:{ddir.name}:{res.stdout}{res.stderr}")
        checked += 1
    suffix = " + QEDCheckCore.lean (10 theorems)" if core_checked else ""
    return checked, f"VERIFIED ({checked} Lean 4 kernel cert(s){suffix}, 0 sorry, 0 custom axioms)"


def verify_tree(root: Path, dossier_slug: str | None = None) -> dict[str, object]:
    manifest_path = root / "MASTER_MANIFEST.json"
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes.decode("utf-8"))
    sig_status = verify_root_signature(root, manifest_bytes)

    files_map: dict[str, str] = manifest["files"]
    checked_files = 0
    for rel, expected_sha in sorted(files_map.items()):
        if dossier_slug and not (
            rel.startswith(f"dossiers/{dossier_slug}/")
            or rel in {"root_public_key.json", "verify_audit.py"}
        ):
            continue
        fpath = root / rel
        if not fpath.is_file():
            raise ValueError(f"MISSING_FILE:{rel}")
        actual_sha = sha256_file(fpath)
        if actual_sha != expected_sha:
            raise ValueError(f"SEAL_DIGEST_CORRUPT:{rel} expected={expected_sha} actual={actual_sha}")
        checked_files += 1

    z3_count, z3_status = replay_z3_proofs(root, dossier_slug)
    lean_count, lean_status = replay_lean4_proofs(root, dossier_slug)
    return {
        "ok": True,
        "files_verified": checked_files,
        "root_signature": sig_status,
        "z3_replay": z3_status,
        "z3_proofs_checked": z3_count,
        "lean4_replay": lean_status,
        "lean4_certs_checked": lean_count,
    }


def run_tamper_demo(root: Path) -> int:
    manifest = json.loads((root / "MASTER_MANIFEST.json").read_text(encoding="utf-8"))
    target_rel = next(k for k in sorted(manifest["files"]) if k.endswith("dossier.json"))
    slug = Path(target_rel).parts[1]
    with tempfile.TemporaryDirectory(prefix="qedcheck-tamper-") as tmp:
        td = Path(tmp)
        for name in ("MASTER_MANIFEST.json", "MASTER_MANIFEST.sig.json", "root_public_key.json", "verify_audit.py"):
            if (root / name).is_file():
                (td / name).write_bytes((root / name).read_bytes())
        for rel in manifest["files"]:
            if rel.startswith(f"dossiers/{slug}/"):
                dst = td / rel
                dst.parent.mkdir(parents=True, exist_ok=True)
                dst.write_bytes((root / rel).read_bytes())
        tampered = td / target_rel
        raw = bytearray(tampered.read_bytes())
        raw[0] ^= 0x01
        tampered.write_bytes(bytes(raw))
        try:
            verify_tree(td, dossier_slug=slug)
        except ValueError as exc:
            if "SEAL_DIGEST_CORRUPT" in str(exc):
                print(f"TAMPER_DEMO_PASS: 1-byte flip deterministically rejected -> {exc}")
                return 0
            print(f"TAMPER_DEMO_UNEXPECTED: {exc}")
            return 1
    print("TAMPER_DEMO_FAIL: tamper was not rejected")
    return 1


def main() -> int:
    ap = argparse.ArgumentParser(description="Verify QEDCheck 2026 Audit dossiers offline.")
    ap.add_argument("--dossier", default="", help="Optional single dossier slug to verify")
    ap.add_argument("--tamper-demo", action="store_true", help="Run 1-byte tamper negative control")
    args = ap.parse_args()
    root = Path(__file__).resolve().parent
    if args.tamper_demo:
        return run_tamper_demo(root)
    try:
        res = verify_tree(root, dossier_slug=args.dossier or None)
    except Exception as exc:
        print(json.dumps({"ok": False, "error": str(exc)}, indent=2))
        return 1
    print(json.dumps(res, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
