-- Standalone Lean 4.37.1 certificate: HKUDS gnn_nodeformer Table 3 vs ablation_results.json
-- Basis points (percentage * 100): paper Val/Test = 8060 (80.60%), json Val = 3220 (32.20%), json Test = 3170 (31.70%).

structure NodeformerFacts where
  paperValBps : Int
  paperTestBps : Int
  jsonValBps : Int
  jsonTestBps : Int
  tolBps : Int
  hPaperVal : paperValBps = 8060
  hPaperTest : paperTestBps = 8060
  hJsonVal : jsonValBps = 3220
  hJsonTest : jsonTestBps = 3170
  hTol : tolBps = 100

theorem phase1_premises_satisfiable : Nonempty NodeformerFacts := by
  refine ⟨{
    paperValBps := 8060
    paperTestBps := 8060
    jsonValBps := 3220
    jsonTestBps := 3170
    tolBps := 100
    hPaperVal := rfl
    hPaperTest := rfl
    hJsonVal := rfl
    hJsonTest := rfl
    hTol := rfl
  }⟩

theorem phase2_claim_incompatible (f : NodeformerFacts) :
    ¬ ((f.paperTestBps - f.jsonTestBps ≤ f.tolBps ∧ f.jsonTestBps - f.paperTestBps ≤ f.tolBps)
       ∨ (f.paperValBps - f.jsonValBps ≤ f.tolBps ∧ f.jsonValBps - f.paperValBps ≤ f.tolBps)) := by
  have h1 := f.hPaperVal
  have h2 := f.hPaperTest
  have h3 := f.hJsonVal
  have h4 := f.hJsonTest
  have h5 := f.hTol
  omega

#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
