-- QEDCheck Lean 4 Kernel Certificate: sakana_v1_weight_initialization_grokking
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2
-- Exact rational clearance: (23/50) * (seed_max - seed_min) <= claimed_ci_hw  <=>  23 * (seed_max - seed_min) <= 50 * claimed_ci_hw.

namespace QEDCheckCert.SakanaWeightInit

def Premises (seed_min seed_max claimed_ci_hw : Int) : Prop :=
  seed_min = 2280 /\ seed_max = 7010 /\ claimed_ci_hw = 298

def ReportedClaim (seed_min seed_max claimed_ci_hw : Int) : Prop :=
  23 * (seed_max - seed_min) <= 50 * claimed_ci_hw

theorem phase1_premises_satisfiable :
    Exists (fun seed_min => Exists (fun seed_max => Exists (fun claimed_ci_hw =>
      Premises seed_min seed_max claimed_ci_hw))) :=
  ⟨2280, 7010, 298, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (seed_min seed_max claimed_ci_hw : Int)
    (hPrem : Premises seed_min seed_max claimed_ci_hw)
    (hClaim : ReportedClaim seed_min seed_max claimed_ci_hw) : False := by
  unfold Premises ReportedClaim at *
  omega

end QEDCheckCert.SakanaWeightInit
