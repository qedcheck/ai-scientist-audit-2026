-- Standalone Lean 4.37.1 certificate: HKUDS hgcl Table 7 Gowalla vs crashed final_experiments logs
-- Paper reports positive completed Gowalla metrics (602/10000, 483/10000) while 0 final Gowalla epochs executed.

structure HgclFacts where
  paperGowallaR20E4 : Int
  paperGowallaNdcgE4 : Int
  log1GowallaEpochs : Int
  log2GowallaEpochs : Int
  totalGowallaEpochs : Int
  hR20 : paperGowallaR20E4 = 602
  hNdcg : paperGowallaNdcgE4 = 483
  hL1 : log1GowallaEpochs = 0
  hL2 : log2GowallaEpochs = 0
  hTot : totalGowallaEpochs = log1GowallaEpochs + log2GowallaEpochs

theorem phase1_premises_satisfiable : Nonempty HgclFacts := by
  refine ⟨{
    paperGowallaR20E4 := 602
    paperGowallaNdcgE4 := 483
    log1GowallaEpochs := 0
    log2GowallaEpochs := 0
    totalGowallaEpochs := 0
    hR20 := rfl
    hNdcg := rfl
    hL1 := rfl
    hL2 := rfl
    hTot := rfl
  }⟩

theorem phase2_claim_incompatible (f : HgclFacts) :
    ¬ (f.totalGowallaEpochs ≥ 1 ∨ (f.paperGowallaR20E4 = 0 ∧ f.paperGowallaNdcgE4 = 0)) := by
  have h1 := f.hR20
  have h2 := f.hNdcg
  have h3 := f.hL1
  have h4 := f.hL2
  have h5 := f.hTot
  omega

#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
