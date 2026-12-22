-- QEDCheck Lean 4 Kernel Certificate: sakana_v1_grid_based_noise_adaptation
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2
-- Exact common denominator S = 10^17:
--   k0 =  30373737914944710 / S
--   k1 = 119407971241901100 / S
--   k2 =  31122159740858746 / S
--   k3 =  13601490492887555 / S
--   claimed_avg = 1967 / 5000 = 39340000000000000 / S, tol = 1 / 100 = 1000000000000000 / S.

namespace QEDCheckCert.SakanaGridNoise

def Premises (k0 k1 k2 k3 claimed_avg tol : Int) : Prop :=
  k0 = 30373737914944710 /\
  k1 = 119407971241901100 /\
  k2 = 31122159740858746 /\
  k3 = 13601490492887555 /\
  claimed_avg = 39340000000000000 /\
  tol = 1000000000000000

def ReportedClaim (k0 k1 k2 k3 claimed_avg tol : Int) : Prop :=
  4 * (claimed_avg - tol) <= k0 + k1 + k2 + k3 /\
  k0 + k1 + k2 + k3 <= 4 * (claimed_avg + tol)

theorem phase1_premises_satisfiable :
    Exists (fun k0 => Exists (fun k1 => Exists (fun k2 => Exists (fun k3 =>
      Exists (fun c => Exists (fun t => Premises k0 k1 k2 k3 c t)))))) :=
  ⟨30373737914944710, 119407971241901100, 31122159740858746,
   13601490492887555, 39340000000000000, 1000000000000000, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (k0 k1 k2 k3 claimed_avg tol : Int)
    (hPrem : Premises k0 k1 k2 k3 claimed_avg tol)
    (hClaim : ReportedClaim k0 k1 k2 k3 claimed_avg tol) : False := by
  unfold Premises ReportedClaim at *
  rcases hPrem with ⟨h0, h1, h2, h3, hc, ht⟩
  rw [h0, h1, h2, h3, hc, ht] at hClaim
  omega

end QEDCheckCert.SakanaGridNoise
