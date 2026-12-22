-- QEDCheck Lean 4 Kernel Certificate: claude_conjecture_c292
-- Mirrors z3_proofs/proof_0_phase1_premises.smt2 & proof_0_phase2_refutation.smt2 (queried 2026-12-21).

namespace QEDCheckCert.ClaudeC292

def Premises (uniprot_total uniprot_active uniprot_inactive : Int) : Prop :=
  uniprot_total = 3 /\ uniprot_active = 2 /\ uniprot_inactive = 1

def ActiveAllClaim (uniprot_total uniprot_active : Int) : Prop :=
  uniprot_active = uniprot_total

theorem phase1_premises_satisfiable :
    Exists (fun t => Exists (fun a => Exists (fun i => Premises t a i))) :=
  ⟨3, 2, 1, by unfold Premises; omega⟩

theorem phase2_claim_incompatible
    (uniprot_total uniprot_active uniprot_inactive : Int)
    (hPrem : Premises uniprot_total uniprot_active uniprot_inactive)
    (hClaim : ActiveAllClaim uniprot_total uniprot_active) : False := by
  unfold Premises ActiveAllClaim at *
  omega

end QEDCheckCert.ClaudeC292
