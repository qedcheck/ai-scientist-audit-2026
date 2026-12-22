-- QEDCheck Lean 4 Kernel Certificate: claude_conjecture_c188
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2 (queried 2026-12-21).

namespace QEDCheckCert.ClaudeC188

def Premises (claimed_models active_models inactive_models confident_total confident_inactive : Int) : Prop :=
  claimed_models = 8 /\ active_models = 2 /\ inactive_models = 6 /\
  confident_total = 6 /\ confident_inactive = 5

def ActiveAllClaim (claimed_models active_models confident_inactive : Int) : Prop :=
  active_models = claimed_models /\ confident_inactive = 0

theorem phase1_premises_satisfiable :
    Exists (fun m => Exists (fun a => Exists (fun i => Exists (fun ct => Exists (fun ci =>
      Premises m a i ct ci))))) :=
  ⟨8, 2, 6, 6, 5, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (claimed_models active_models inactive_models confident_total confident_inactive : Int)
    (hPrem : Premises claimed_models active_models inactive_models confident_total confident_inactive)
    (hClaim : ActiveAllClaim claimed_models active_models confident_inactive) : False := by
  unfold Premises ActiveAllClaim at *
  omega

end QEDCheckCert.ClaudeC188
