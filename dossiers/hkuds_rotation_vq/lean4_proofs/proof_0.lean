-- Standalone Lean 4.37.1 certificate: HKUDS rotation_vq Table 2 Final Small vs model_size_small JSON
-- Perplexity scaled by 10^4 (3176000 vs 1959646); loss scaled by 10^6 (45100 vs 55467).

structure RotVqFacts where
  paperSmallPplE4 : Int
  jsonSmallPplE4 : Int
  paperSmallLossE6 : Int
  jsonSmallLossE6 : Int
  pplTolE4 : Int
  lossTolE6 : Int
  hPP : paperSmallPplE4 = 3176000
  hJP : jsonSmallPplE4 = 1959646
  hPL : paperSmallLossE6 = 45100
  hJL : jsonSmallLossE6 = 55467
  hPTol : pplTolE4 = 10000
  hLTol : lossTolE6 = 1000

theorem phase1_premises_satisfiable : Nonempty RotVqFacts := by
  refine ⟨{
    paperSmallPplE4 := 3176000
    jsonSmallPplE4 := 1959646
    paperSmallLossE6 := 45100
    jsonSmallLossE6 := 55467
    pplTolE4 := 10000
    lossTolE6 := 1000
    hPP := rfl
    hJP := rfl
    hPL := rfl
    hJL := rfl
    hPTol := rfl
    hLTol := rfl
  }⟩

theorem phase2_claim_incompatible (f : RotVqFacts) :
    ¬ ((f.paperSmallPplE4 - f.jsonSmallPplE4 ≤ f.pplTolE4 ∧ f.jsonSmallPplE4 - f.paperSmallPplE4 ≤ f.pplTolE4)
       ∨ (f.jsonSmallLossE6 - f.paperSmallLossE6 ≤ f.lossTolE6 ∧ f.paperSmallLossE6 - f.jsonSmallLossE6 ≤ f.lossTolE6)) := by
  have h1 := f.hPP
  have h2 := f.hJP
  have h3 := f.hPL
  have h4 := f.hJL
  have h5 := f.hPTol
  have h6 := f.hLTol
  omega

#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
