-- QEDCheck Lean 4 Kernel Certificate: claude_conjecture_c304
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2 (queried 2026-12-21).

namespace QEDCheckCert.ClaudeC304

def Premises (dat4_cited dat4_current dat4_non_current focal_refseq_suppressed : Int) : Prop :=
  dat4_cited = 96 /\ dat4_current = 81 /\ dat4_non_current = 15 /\ focal_refseq_suppressed = 1

def ActiveAllClaim (dat4_cited dat4_current focal_refseq_suppressed : Int) : Prop :=
  dat4_current = dat4_cited /\ focal_refseq_suppressed = 0

theorem phase1_premises_satisfiable :
    Exists (fun c => Exists (fun cur => Exists (fun nc => Exists (fun fs => Premises c cur nc fs)))) :=
  ⟨96, 81, 15, 1, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (dat4_cited dat4_current dat4_non_current focal_refseq_suppressed : Int)
    (hPrem : Premises dat4_cited dat4_current dat4_non_current focal_refseq_suppressed)
    (hClaim : ActiveAllClaim dat4_cited dat4_current focal_refseq_suppressed) : False := by
  unfold Premises ActiveAllClaim at *
  omega

end QEDCheckCert.ClaudeC304
