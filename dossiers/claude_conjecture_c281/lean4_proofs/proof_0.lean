-- QEDCheck Lean 4 Kernel Certificate: claude_conjecture_c281
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2 (queried 2026-12-21).

namespace QEDCheckCert.ClaudeC281

def Premises (refseq_total refseq_suppressed refseq_replaced : Int) : Prop :=
  refseq_total = 5 /\ refseq_suppressed = 1 /\ refseq_replaced = 1

def ActiveAllClaim (refseq_suppressed refseq_replaced : Int) : Prop :=
  refseq_suppressed = 0 /\ refseq_replaced = 0

theorem phase1_premises_satisfiable :
    Exists (fun t => Exists (fun s => Exists (fun r => Premises t s r))) :=
  ⟨5, 1, 1, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (refseq_total refseq_suppressed refseq_replaced : Int)
    (hPrem : Premises refseq_total refseq_suppressed refseq_replaced)
    (hClaim : ActiveAllClaim refseq_suppressed refseq_replaced) : False := by
  unfold Premises ActiveAllClaim at *
  omega

end QEDCheckCert.ClaudeC281
