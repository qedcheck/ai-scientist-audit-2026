-- Standalone Lean 4.37.1 certificate: HKUDS dccf Table 3/5 vs training and revision logs
-- Scaled by 10^4 to exact integers.

structure DccfFacts where
  paperProposedR20E4 : Int
  paperHierR40E4 : Int
  logMaxR20E4 : Int
  logRevHierR40E4 : Int
  tolE4 : Int
  hProp : paperProposedR20E4 = 774
  hHier : paperHierR40E4 = 1226
  hLogMax : logMaxR20E4 = 464
  hLogRev : logRevHierR40E4 = 0
  hTol : tolE4 = 50

theorem phase1_premises_satisfiable : Nonempty DccfFacts := by
  refine ⟨{
    paperProposedR20E4 := 774
    paperHierR40E4 := 1226
    logMaxR20E4 := 464
    logRevHierR40E4 := 0
    tolE4 := 50
    hProp := rfl
    hHier := rfl
    hLogMax := rfl
    hLogRev := rfl
    hTol := rfl
  }⟩

theorem phase2_claim_incompatible (f : DccfFacts) :
    ¬ ((f.paperProposedR20E4 - f.logMaxR20E4 ≤ f.tolE4 ∧ f.logMaxR20E4 - f.paperProposedR20E4 ≤ f.tolE4)
       ∨ (f.paperHierR40E4 - f.logRevHierR40E4 ≤ f.tolE4 ∧ f.logRevHierR40E4 - f.paperHierR40E4 ≤ f.tolE4)) := by
  have h1 := f.hProp
  have h2 := f.hHier
  have h3 := f.hLogMax
  have h4 := f.hLogRev
  have h5 := f.hTol
  omega

#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
