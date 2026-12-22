-- QEDCheck Lean 4 Kernel Certificate: claude_conjecture_c151
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2 (queried 2026-12-21).

namespace QEDCheckCert.ClaudeC151

def Premises (cited_models active_models inactive_models : Int) : Prop :=
  cited_models = 6 /\ active_models = 0 /\ inactive_models = 6

def ActiveAllClaim (cited_models active_models : Int) : Prop :=
  active_models = cited_models

theorem phase1_premises_satisfiable :
    Exists (fun c => Exists (fun a => Exists (fun i => Premises c a i))) :=
  ⟨6, 0, 6, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (cited_models active_models inactive_models : Int)
    (hPrem : Premises cited_models active_models inactive_models)
    (hClaim : ActiveAllClaim cited_models active_models) : False := by
  unfold Premises ActiveAllClaim at *
  omega

end QEDCheckCert.ClaudeC151
