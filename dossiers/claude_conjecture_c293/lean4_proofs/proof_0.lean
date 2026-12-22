-- QEDCheck Lean 4 Kernel Certificate: claude_conjecture_c293
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2 (queried 2026-12-21).

namespace QEDCheckCert.ClaudeC293

def Premises (refseq_total refseq_active refseq_suppressed : Int) : Prop :=
  refseq_total = 4 /\ refseq_active = 3 /\ refseq_suppressed = 1

def ActiveAllClaim (refseq_total refseq_active : Int) : Prop :=
  refseq_active = refseq_total

theorem phase1_premises_satisfiable :
    Exists (fun t => Exists (fun a => Exists (fun s => Premises t a s))) :=
  ⟨4, 3, 1, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (refseq_total refseq_active refseq_suppressed : Int)
    (hPrem : Premises refseq_total refseq_active refseq_suppressed)
    (hClaim : ActiveAllClaim refseq_total refseq_active) : False := by
  unfold Premises ActiveAllClaim at *
  omega

end QEDCheckCert.ClaudeC293
