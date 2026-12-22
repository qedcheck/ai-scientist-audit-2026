-- Standalone Lean 4.37.1 certificate: Cloudcast-seed1 cost contradiction
-- Scaled by 10^6 to exact integers:
-- Abstract / Table 2 final = 618.09 (618090000)
-- Table 1 Ours             = 1089.146007 (1089146007)
-- Table 2 pure DW          = 618.10 (618100000) = 5 * 123.62 (123620000)

structure CloudcastFacts where
  absCostE6 : Int
  tbl1CostE6 : Int
  tbl2DwE6 : Int
  avgPerCfgE6 : Int
  cfgCount : Int
  hAbs : absCostE6 = 618090000
  hTbl1 : tbl1CostE6 = 1089146007
  hTbl2Dw : tbl2DwE6 = 618100000
  hAvg : avgPerCfgE6 = 123620000
  hCfg : cfgCount = 5

theorem phase1_premises_satisfiable : Nonempty CloudcastFacts := by
  refine ⟨{
    absCostE6 := 618090000
    tbl1CostE6 := 1089146007
    tbl2DwE6 := 618100000
    avgPerCfgE6 := 123620000
    cfgCount := 5
    hAbs := rfl
    hTbl1 := rfl
    hTbl2Dw := rfl
    hAvg := rfl
    hCfg := rfl
  }⟩

theorem phase2_claim_incompatible (f : CloudcastFacts) :
    ¬ (f.absCostE6 = f.tbl1CostE6 ∨ f.cfgCount * f.avgPerCfgE6 = f.tbl1CostE6) := by
  rw [f.hAbs, f.hTbl1, f.hAvg, f.hCfg]
  omega
