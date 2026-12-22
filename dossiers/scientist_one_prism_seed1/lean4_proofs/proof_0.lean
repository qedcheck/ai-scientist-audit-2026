-- Standalone Lean 4.37.1 certificate: Prism-seed1 score contradiction
-- Scaled by 100 to exact integers:
-- Abstract / Table 1 Ours = 26.26 (2626)
-- Fig. 2 claimed highest  = 0.95  (95)
-- Table 1 AdaEvolve       = 26.30 (2630)
-- Table 1 EvoX            = 30.52 (3052)

structure PrismFacts where
  absScoreE2 : Int
  tbl1OursE2 : Int
  fig2ScoreE2 : Int
  adaScoreE2 : Int
  evoxScoreE2 : Int
  hAbs : absScoreE2 = 2626
  hOurs : tbl1OursE2 = 2626
  hFig2 : fig2ScoreE2 = 95
  hAda : adaScoreE2 = 2630
  hEvox : evoxScoreE2 = 3052

theorem phase1_premises_satisfiable : Nonempty PrismFacts := by
  refine ⟨{
    absScoreE2 := 2626
    tbl1OursE2 := 2626
    fig2ScoreE2 := 95
    adaScoreE2 := 2630
    evoxScoreE2 := 3052
    hAbs := rfl
    hOurs := rfl
    hFig2 := rfl
    hAda := rfl
    hEvox := rfl
  }⟩

theorem phase2_claim_incompatible (f : PrismFacts) :
    ¬ (f.fig2ScoreE2 = f.tbl1OursE2 ∨ (f.tbl1OursE2 ≥ f.evoxScoreE2 ∧ f.tbl1OursE2 ≥ f.adaScoreE2)) := by
  rw [f.hOurs, f.hFig2, f.hAda, f.hEvox]
  omega
