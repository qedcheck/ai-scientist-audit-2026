-- QEDCheck Lean 4 Kernel Certificate: sakana_v1_dual_expert_denoiser
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2
-- Exact common denominator S = 5*10^16:
--   c0 = 4491352379452497 / 12500000000000000 = 17965409517809988 / S
--   c1 = 3548752521015737 / 10000000000000000 = 17743762605078685 / S
--   c4 = 23504777948486047 / 50000000000000000 = 23504777948486047 / S
-- Claim: |(c0 - ci)*100/c0 - 31/5| <= 1/2 for i in {1, 4}
--   <=> 57 * c0 <= 1000 * (c0 - ci) <= 67 * c0.

namespace QEDCheckCert.SakanaDualExpert

def Premises (c0 c1 c4 : Int) : Prop :=
  c0 = 17965409517809988 /\
  c1 = 17743762605078685 /\
  c4 = 23504777948486047

def WithinTol (c0 ci : Int) : Prop :=
  57 * c0 <= 1000 * (c0 - ci) /\ 1000 * (c0 - ci) <= 67 * c0

def ReportedClaim (c0 c1 c4 : Int) : Prop :=
  WithinTol c0 c1 \/ WithinTol c0 c4

theorem phase1_premises_satisfiable :
    Exists (fun c0 => Exists (fun c1 => Exists (fun c4 => Premises c0 c1 c4))) :=
  ⟨17965409517809988, 17743762605078685, 23504777948486047, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (c0 c1 c4 : Int)
    (hPrem : Premises c0 c1 c4)
    (hClaim : ReportedClaim c0 c1 c4) : False := by
  unfold Premises ReportedClaim WithinTol at *
  rcases hPrem with ⟨h0, h1, h4⟩
  rw [h0, h1, h4] at hClaim
  omega

end QEDCheckCert.SakanaDualExpert
