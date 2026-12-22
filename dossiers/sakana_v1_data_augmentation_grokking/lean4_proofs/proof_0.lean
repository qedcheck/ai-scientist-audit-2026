-- QEDCheck Lean 4 Kernel Certificate: sakana_v1_data_augmentation_grokking
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2
-- Exact common denominator S = 10^13:
--   add_base = 4726666666666667 / (2*10^12) = 23633333333333335 / 10^13
--   add_best = 3966666666666667 / (5*10^12) =  7933333333333334 / 10^13
-- Claim: |((add_base - add_best)*100 / add_base) - 76| <= 1
--   <=> 75 * add_base_num <= (add_base_num - add_best_num) * 100 <= 77 * add_base_num.

namespace QEDCheckCert.SakanaDataAug

def Premises (add_base_num add_best_num claimed_pct : Int) : Prop :=
  add_base_num = 23633333333333335 /\
  add_best_num = 7933333333333334 /\
  claimed_pct = 76

def ReportedClaim (add_base_num add_best_num claimed_pct : Int) : Prop :=
  (claimed_pct - 1) * add_base_num <= (add_base_num - add_best_num) * 100 /\
  (add_base_num - add_best_num) * 100 <= (claimed_pct + 1) * add_base_num

theorem phase1_premises_satisfiable :
    Exists (fun b => Exists (fun r => Exists (fun p => Premises b r p))) :=
  ⟨23633333333333335, 7933333333333334, 76, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (add_base_num add_best_num claimed_pct : Int)
    (hPrem : Premises add_base_num add_best_num claimed_pct)
    (hClaim : ReportedClaim add_base_num add_best_num claimed_pct) : False := by
  unfold Premises ReportedClaim at *
  rcases hPrem with ⟨h1, h2, h3⟩
  rw [h1, h2, h3] at hClaim
  omega

end QEDCheckCert.SakanaDataAug
