-- Standalone Lean 4.37.1 certificate: 3D Object Detection HSC-PE audit
-- Full model score (0.17634 -> 17634) vs raw binary map ablation (0.17657 -> 17657),
-- Table 2 rounded scores (1763 vs 1766), BEV channels (11 + 32 = 43), and classes (9 vs 3).

structure DetectionFacts where
  fullScoreE5 : Int
  rawMapScoreE5 : Int
  fullTblE4 : Int
  rawTblE4 : Int
  bevDim : Int
  peDim : Int
  convInCh : Int
  codeNumClasses : Int
  paperNamedClasses : Int
  cameraLoads : Int
  hFull : fullScoreE5 = 17634
  hRaw : rawMapScoreE5 = 17657
  hFullTbl : fullTblE4 = 1763
  hRawTbl : rawTblE4 = 1766
  hBev : bevDim = 11
  hPe : peDim = 32
  hConv : convInCh = bevDim + peDim
  hClsCode : codeNumClasses = 9
  hClsPaper : paperNamedClasses = 3
  hCam : cameraLoads = 0

theorem phase1_premises_satisfiable : Nonempty DetectionFacts := by
  refine ⟨{
    fullScoreE5 := 17634
    rawMapScoreE5 := 17657
    fullTblE4 := 1763
    rawTblE4 := 1766
    bevDim := 11
    peDim := 32
    convInCh := 43
    codeNumClasses := 9
    paperNamedClasses := 3
    cameraLoads := 0
    hFull := rfl
    hRaw := rfl
    hFullTbl := rfl
    hRawTbl := rfl
    hBev := rfl
    hPe := rfl
    hConv := rfl
    hClsCode := rfl
    hClsPaper := rfl
    hCam := rfl
  }⟩

theorem phase2_claim_incompatible (f : DetectionFacts) :
    ¬ (f.fullScoreE5 ≥ f.rawMapScoreE5 ∨ f.fullTblE4 ≥ f.rawTblE4
       ∨ f.codeNumClasses = f.paperNamedClasses ∨ f.convInCh ≠ 43 ∨ f.cameraLoads > 0) := by
  have h1 := f.hFull
  have h2 := f.hRaw
  have h3 := f.hFullTbl
  have h4 := f.hRawTbl
  have h5 := f.hBev
  have h6 := f.hPe
  have h7 := f.hConv
  have h8 := f.hClsCode
  have h9 := f.hClsPaper
  have h10 := f.hCam
  omega
