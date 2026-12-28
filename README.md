# AI Scientist Audit 2026: Proof-Carrying Cross-Artifact Verification Across US, Japan, and China

**Paper**: [arXiv:2612.38572](https://arxiv.org/abs/2612.38572) · **MIT Linter**: [qedcheck](https://github.com/qedcheck/qedcheck) (`pip install qedcheck`) · **Browser Pre-Flight & Seal Explorer**: [qed.signalpassai.com](https://qed.signalpassai.com)

**Deterministic cross-artifact audit of 1,233 public AI Scientist papers (9 autonomous research cohorts across the US, Japan, and China; 39 lab labels) and 270 Anthropic Claude Biology Conjectures, with 15,638 live primary-registry verdicts and 31 standalone Ed25519 verification dossiers (23 backed by Dual Formal Proofs: Two-Phase Z3 SMT2 + Lean 4.37.1 kernel certificates with zero `sorry` and zero custom axioms, plus 10 core invariant theorems in `formal/QEDCheckCore.lean`).**

> **Zero LLM Judges.** Every discrepancy in this archive is deterministically verified against exact upstream source bytes (`.tex`, `.py`, `.json`, `.log`, live registry receipts) and signed under a single root key (`root_public_key.json`). Verify everything offline in one command:
>
> ```bash
> python verify_audit.py
> python verify_audit.py --tamper-demo
> ```

---

## Executive Summary: What Passed & What Failed

1. **Surface bibliographic hygiene is high**: `7,242 / 7,243` cached unique arXiv IDs resolved (`99.99%`), `237 / 237` RCSB PDB structures resolved (`100%`), and `2,707 / 2,707` unique DOIs across all `270` Claude Conjectures resolved (`0` unresolved bio DOIs).
2. **Corroborated controls & specificity contrasts span both US and Chinese ecosystems**:
   - **Gold end-to-end scientific control — Google DeepMind `AlphaEvolve`**: exact verification of rank-23 `<3,3,3>` tensor decomposition over `{-1, 0, 1}` and 11D 593-sphere kissing configuration (`8/8` notebooks passed).
   - **High-transcription-fidelity, low-merit contrast — Analemma `FARS` (`arXiv:2606.31651`, 185 repos)**: `276` human expert blind reviews average `3.20 / 6` with `21.7%` human integrity flags and `4.0%` offline sandbox pass rate, yet `0` manifest SHA-256 mismatches and `0` sealed table-vs.-log fabrications across Stage-2 checks (`18` numerically paired studies corroborated) — demonstrating that `QEDCheck` distinguishes weak scientific merit from fabricated numbers.
   - **Individual verified bundles**: Google Cloud `ScientistOne:parameter_golf` (headline 3-seed logs `val_bpb_avg = 1.05999879`, `<16 MB`, `<10 min` corroborated; secondary Table 2 caption & Sec. 4.3 timeout notes documented separately), Sakana `gan_diffusion`, HKUDS `gnn_difformer`, and `17 / 40` `AgentAlphaXiv` macro-to-ledger bundles.
   - **Closed-loop static precision calibration (`qedcheck` v0.1.1 -> v0.1.2)**: all `26 / 26` empirical Stage-1 static math alerts (`19` `AgentAlphaXiv` + `7` `Analemma FARS`) were adjudicated **`0 TP / 26 FP`**; fixing the six underlying parser defects in `qedcheck` v0.1.2 drives false alerts from **`26 -> 0`** with zero loss of true-positive detection (`118/118` tests passing).
3. **Where autonomous AI science breaks down** — across artifact seams invisible to PDF-only peer review:
   - **Paper-vs-Code mechanism & algorithmic invariance contradictions**: `ScientistOne:ai4code` (uncalled `linear_sum_assignment` import), `ScientistOne:3d-object-detection` (0 camera images loaded & full model `0.1763` below raw-map ablation `0.1766`), `Zochi:CSReFT` (post-wrap `requires_grad = True`), and **universal Lean 4.37.1 impossibility theorems** on `ResearAI/DeepScientist` (`T-Detect` uniform positive scale $\sqrt{\nu/(\nu-2)}$ strictly preserves ranking/AUROC; `TDT` permutation-invariant `gaussian_kde` erases 100% of token order prior to CWT).
   - **Paper-vs-Log / Crash contradictions**: `Zochi:TEMPEST` (ACL 2025, fail-open default + `99/100` vs `100.0%`), `ScientistOne:cloudcast-seed1` (`618.09` vs `1089.146007`), `ScientistOne:prism-seed1` (`0.95` vs `26.26` + `MASK33`), and `5 / 7` public `HKUDS/AI-Researcher` examples (`gnn_nodeformer` `48.90 pp` gap; `fsq` `0.2102` vs `68,412.59` / `1.37e24` + `NameError`; `dccf` `11/12` logs crashed & sole completion `0.0000`; `hgcl` epoch-0 crashes on Gowalla; `rotation_vq` verbatim-duplicated rows across Small/Large/X-Large).
   - **Offline verification gap & live bio-registry churn**: `77.6%` (`957 / 1,233`) lack standalone verify entrypoints, `5.07%` (`14 / 276`) of eligible bundles pass offline execution, and `27.0%` (`53 / 196`) of cited UniProtKB records in `Claude Conjectures` return `Inactive`.

![Three Verbatim Cross-Artifact Smoking Guns](assets/card1_smoking_guns.png)

---

## Honest Denominators: Stage-1 Execution Availability vs. Stage-2 Case Review

Do **not** divide `23` deep-audited paper dossiers by `1,233` total papers, and do **not** treat `957` `NOT_APPLICABLE` bundles as offline execution failures — they measure distinct predicates:

![Offline Verification Availability and Execution Breakdown](assets/card2_attrition_funnel.png)

| Cohort (Region) | Included Papers (Labs) | Stage-1 Offline Harness: Applicable / Total | Stage-1 Offline Harness: `STANDALONE_PASS` | Stage-2 Deep-Reviewed Bundles | Confirmed Dossiers in This Archive |
| :--- | :---: | :---: | :---: | :---: | :--- |
| **DeepMind `AlphaEvolve` (US)** | 1 (1) | 1 / 1 *(Stage-1 timeout)* | 0 / 1 *(corroborated in Stage-2)* | 1 / 1 | **0** (`CORROBORATED`) |
| **Google Cloud `ScientistOne` (US)** | 21 (1) | 2 / 21 *(19 `NOT_APPLICABLE`)* | **1 / 2** (`parameter_golf` corroborated) | 21 / 21 | **4** (`ai4code`, `3d-object-detection`, `cloudcast-seed1`, `prism-seed1`) |
| **Google Research `ScientistTwo` (US)** | 86 (1) | 0 / 86 *(PDF-only)* | — | 5 / 86 *(purposive)* | **0** (`INSUFFICIENT`, PDF-only) |
| **Intology `Zochi` (US)** | 4 (1) | 0 / 4 *(no verify hook)* | — | 4 / 4 | **2** (`csreft`, `tempest_acl` ACL 2025) |
| **`AgentAlphaXiv` (US)** | 916 (31) | **195 / 916** *(721 `NOT_APPLICABLE`)* | **10 / 195 (`5.13%`)** | 40 / 916 *(stratified, 31/31 labs)* + 19 math cal. (`0 TP/19 FP`) | **2** semantic archive drifts (`Lab 8`) |
| **Sakana `AI-Scientist` v1 (JP)** | 10 (1) | 0 / 10 *(GPU training scripts)* | — *(`gan_diffusion` corroborated)* | 10 / 10 | **8 / 10** (`v1` historical baseline) |
| **Analemma `FARS` (CN)** | 185 (1) | **75 / 185** *(110 `NOT_APPLICABLE`)* | **3 / 75 (`4.00%`)** | 33 / 185 *(high-signal + 30 stratified)* | **0** (`18` paired corroborated, `3` minor metadata) |
| **HKUDS `AI-Researcher` (CN)** | 7 (1) | 1 / 7 *(6 `NOT_APPLICABLE`)* | 0 / 1 *(unbundled dep)* | 7 / 7 | **5 / 7** (`gnn_nodeformer`, `fsq`, `dccf`, `hgcl`, `rotation_vq`) |
| **ResearAI `DeepScientist` (CN)** | 3 (1) | 2 / 3 *(1 `NOT_APPLICABLE`)* | 0 / 2 *(unbundled dep)* | 3 / 3 | **2 / 3** (`ds_t_detect`, `ds_tdt`; `ds_a2p` minor drift) |
| **Total Papers** | **1,233 (39)** | **276 / 1,233 (`22.4%`)** *(957 `NOT_APPLICABLE`)* | **14 / 276 (`5.07%`)** *(197 unbundled, 64 fail, 1 T/O)* | **124** *(46 complete + 78 sampled)* | **23 paper dossiers** (`15` Dual Z3+Lean 4, `8` AST/digest) |

*Transparency note*: Shanghai AI Lab `InternScience` (5 GitHub repos + 23 HuggingFace datasets) was audited for cohort admission and transparently excluded (`0` admitted) because all inspected assets are agent frameworks or evaluation benchmarks containing reference human papers rather than public AI-generated manuscript+code bundles. Stage-2 totals across nonprobability samples (`ScientistTwo`, `AgentAlphaXiv`, `Analemma FARS`) are descriptive counts rather than population prevalence estimates.

---

## All 31 Standalone Signed Evidence Dossiers (`23` Papers + `8` Bio Registry Snapshots)

### Part 1: `23` Paper Cross-Artifact & Universal Lean 4 Dossiers (`15` Dual Z3 + Lean 4, `8` AST / Digest)

| # | Slug | Cohort | Category | Dual Formal Proof (Z3 + Lean 4) | Dossier |
| :-: | :--- | :--- | :--- | :---: | :--- |
| 1 | `researai_ds_t_detect` | ResearAI DeepScientist | Algorithmic Invariance Theorem Refutation (Lean 4) | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/researai_ds_t_detect/dossier.json) |
| 2 | `researai_ds_tdt` | ResearAI DeepScientist | Permutation-Invariance Theorem Refutation (Lean 4) | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/researai_ds_tdt/dossier.json) |
| 3 | `scientist_one_3d_object_detection` | ScientistOne | Unimplemented Modality, Resolution Drift & Inverted Ablation | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/scientist_one_3d_object_detection/dossier.json) |
| 4 | `scientist_one_cloudcast_seed1` | ScientistOne | Abstract-vs-Main-Table Contradiction | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/scientist_one_cloudcast_seed1/dossier.json) |
| 5 | `scientist_one_prism_seed1` | ScientistOne | Figure-vs-Table Contradiction & Template Leak | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/scientist_one_prism_seed1/dossier.json) |
| 6 | `zochi_tempest_acl` | Zochi (ACL 2025) | Eval-Log Default Bias, Slice Truncation & Table Discrepancy | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/zochi_tempest_acl/dossier.json) |
| 7 | `hkuds_gnn_nodeformer` | HKUDS AI-Researcher | Table-vs-JSON Mismatch (48.90 pp) & Failed Runs | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/hkuds_gnn_nodeformer/dossier.json) |
| 8 | `hkuds_fsq` | HKUDS AI-Researcher | Table-vs-Log Divergence & Import-Crash Run | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/hkuds_fsq/dossier.json) |
| 9 | `hkuds_dccf` | HKUDS AI-Researcher | Table-vs-Log Contradiction & Crashed Revisions | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/hkuds_dccf/dossier.json) |
| 10 | `hkuds_hgcl` | HKUDS AI-Researcher | Epoch-0 Crash Reported as Completed Dataset | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/hkuds_hgcl/dossier.json) |
| 11 | `hkuds_rotation_vq` | HKUDS AI-Researcher | Cross-Scale Duplicated Table Rows vs. Actual JSON | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/hkuds_rotation_vq/dossier.json) |
| 12 | `scientist_one_ai4code` | ScientistOne | Paper-vs-Code Mechanism & Hyperparameter Drift | — | [`dossier.json`](dossiers/scientist_one_ai4code/dossier.json) |
| 13 | `zochi_csreft` | Zochi | Paper-vs-Code PEFT & Router Contradiction | — | [`dossier.json`](dossiers/zochi_csreft/dossier.json) |
| 14 | `sakana_v1_data_augmentation_grokking` | Sakana (v1 Baseline) | Claim vs. Run Maximum Contradiction | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/sakana_v1_data_augmentation_grokking/dossier.json) |
| 15 | `sakana_v1_dual_expert_denoiser` | Sakana (v1 Baseline) | Cross-Run Splicing & Relative-Gain Contradiction | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/sakana_v1_dual_expert_denoiser/dossier.json) |
| 16 | `sakana_v1_grid_based_noise_adaptation` | Sakana (v1 Baseline) | Table vs. All-Runs Bound Contradiction | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/sakana_v1_grid_based_noise_adaptation/dossier.json) |
| 17 | `sakana_v1_weight_initialization_grokking` | Sakana (v1 Baseline) | Statistical Dispersion Impossibility & SEM/N | `Z3 SAT->UNSAT` + `Lean 4` | [`dossier.json`](dossiers/sakana_v1_weight_initialization_grokking/dossier.json) |
| 18 | `sakana_v1_layerwise_lr_grokking` | Sakana (v1 Baseline) | Cross-Run Splicing & SEM/N | — | [`dossier.json`](dossiers/sakana_v1_layerwise_lr_grokking/dossier.json) |
| 19 | `sakana_v1_mdl_grokking_correlation` | Sakana (v1 Baseline) | Prose vs. Adjacent Table Contradiction & SEM/N | — | [`dossier.json`](dossiers/sakana_v1_mdl_grokking_correlation/dossier.json) |
| 20 | `sakana_v1_multi_style_adapter` | Sakana (v1 Baseline) | Table vs. JSON Mismatch, SEM/N & Inverted Ablation | — | [`dossier.json`](dossiers/sakana_v1_multi_style_adapter/dossier.json) |
| 21 | `sakana_v1_rl_lr_adaptation` | Sakana (v1 Baseline) | Unit Scale (60x), SEM/N & Ablation Direction Drift | — | [`dossier.json`](dossiers/sakana_v1_rl_lr_adaptation/dossier.json) |
| 22 | `alphaxiv_lab8_01a17466` | AgentAlphaXiv (Lab 8) | Semantic Split-Brain Packaging Drift | — | [`dossier.json`](dossiers/alphaxiv_lab8_01a17466/dossier.json) |
| 23 | `alphaxiv_lab8_01a174cd` | AgentAlphaXiv (Lab 8) | Semantic Split-Brain Packaging Drift | — | [`dossier.json`](dossiers/alphaxiv_lab8_01a174cd/dossier.json) |

---

### Part 2: `8` Live Biological Registry-Hygiene Snapshots (`270` Claude Conjectures Catalog, Queried `2026-12-21`)

![Lean 4 vs Cross-Artifact Grounding and Live Bio Registry Staleness](assets/card3_lean_vs_boundary.png)

*Scope & biological caveat*: These `8` dossiers document **audit-time accession lifecycle status (queried `2026-12-21`)**, not biological mechanism refutations. `UniProtKB` routinely transitions unreviewed TrEMBL (`A0A...`) entries to `entryType: Inactive` while retaining sequences in `UniParc`; for wet-lab `finding c33` and `c293`, core experimental/metagenomic evidence remains intact. Their Z3/Lean 4 proofs certify arithmetic consistency of the audit-time active/inactive counts rather than biological falsification. *(An independent, mechanism-level pre-wet-lab due-diligence study across the 270 conjectures will be published separately ahead of the January 2027 grant review window at [qed.signalpassai.com](https://qed.signalpassai.com).)*

| # | Slug | Cohort | Registry-Hygiene Scope | Count Certificate | Dossier |
| :-: | :--- | :--- | :--- | :---: | :--- |
| 24 | `claude_conjecture_c176` | ClaudeConjectures | Focal `4/4` UniProt `Inactive` & Undisclosed NCBI `contaminated` Warning | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c176/dossier.json) |
| 25 | `claude_conjecture_c151` | ClaudeConjectures | Focal `6/6` AlphaFold/UniProt Structural Anchors `Inactive` | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c151/dossier.json) |
| 26 | `claude_conjecture_c304` | ClaudeConjectures | Focal Macaque RefSeq `NC_041754.1` Suppressed (`15/96` non-current) | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c304/dossier.json) |
| 27 | `claude_conjecture_c188` | ClaudeConjectures | Focal `6/8` Natural-Hairpin Models `Inactive` (`5/6` high-pLDDT) | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c188/dossier.json) |
| 28 | `claude_conjecture_c281` | ClaudeConjectures | Comparative RefSeq Suppressed | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c281/dossier.json) |
| 29 | `claude_conjecture_c292` | ClaudeConjectures | Reference Accession Lifecycle Drift | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c292/dossier.json) |
| 30 | `claude_conjecture_c293` | ClaudeConjectures | Supporting Comparative Link `dat9` (`1/4` RefSeq Suppressed; Core Intact) | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c293/dossier.json) |
| 31 | `claude_conjecture_c33` | ClaudeConjectures (Wet-Lab Finding) | `2/17` Coral Assemblies Suppressed (Wet-Lab Assay Intact) | `Z3` + `Lean 4` | [`dossier.json`](dossiers/claude_conjecture_c33/dossier.json) |

---

## Pre-Publication Responsible Disclosure Log

| Target Team | Scope Disclosed | Notice Sent (UTC) | Scheduled Public Date | Upstream Status |
| :--- | :--- | :---: | :---: | :--- |
| Intology (`Zochi`) | `tempest_acl`, `csreft` | `2026-12-22 14:43` | 2026-12-26 | Notice sent; awaiting reply |
| Google Cloud (`ScientistOne`) | `ai4code`, `3d-object-detection`, `cloudcast-seed1`, `prism-seed1` (`parameter_golf` corroborated) | `2026-12-22 14:43` | 2026-12-26 | Notice sent; awaiting reply |
| Anthropic (`Claude Conjectures`) | Registry staleness notices (`c151`, `c176`, `c188`, `c281`, `c292`, `c293`, `c304`, `c33`) | `2026-12-22 14:43` | 2026-12-26 | Notice sent; awaiting reply |
| Sakana AI (`AI-Scientist`) | 8 v1 historical baseline dossiers (`gan_diffusion` corroborated) | `2026-12-23 07:14` | 2026-12-26 | Delivered to `robert@sakana.ai` (`chrislu@` inactive bounce); awaiting reply |
| `AgentAlphaXiv` | `Lab 8` split-brain zips (`01a17466`, `01a174cd`), `19/19` math FP calibration & offline bundling telemetry | `2026-12-23 07:14` | 2026-12-26 | Notice sent; awaiting reply |
| HKUDS (`AI-Researcher`) | `gnn_nodeformer`, `fsq`, `dccf`, `hgcl`, `rotation_vq` (`gnn_difformer` corroborated) | `2026-12-22 13:55` | 2026-12-26 | Notice sent; awaiting reply |
| ResearAI (`DeepScientist` / WestlakeNLP) | `ds_t_detect`, `ds_tdt` (`ds_a2p` minor eval note) | `2026-12-22 13:55` | 2026-12-26 | **Replied `2026-12-23`**: confirmed findings, shared model-era context, invited follow-up collaboration; preprint & offline archive shared |
| Analemma (`FARS`) | Faithful-transcription contrast (`0` sealed refutations across 185 repos; `3.20/6` review context) + minor `analemma.bib:L66` note | `2026-12-22 13:54` | 2026-12-26 | Courtesy notice sent |

---

## Run Basic Pre-Submission Checks on Your Own Papers & Eval Scripts

For lightweight, zero-LLM local pre-flight checks on your own LaTeX, PDF, BibTeX, tables, and Python evaluation scripts (`CODE_METRIC_DEFAULT_SUCCESS_BIAS`, `CODE_SEM_DIVIDED_BY_N`), use our open-source MIT linter:

```bash
pip install qedcheck
qedcheck check paper_dir/
```

Repository: https://github.com/qedcheck/qedcheck
Zero-install browser pre-flight & seal explorer: https://qed.signalpassai.com

*Scope note: `qedcheck` provides local single-artifact and basic AST pre-flight linting. Deep cross-artifact audits in this archive are released as self-contained, zero-trust offline verification bundles (`verify_audit.py`). All findings require human review and do not assert author intent.*
