-- Standalone Lean 4.37.1 certificate: HKUDS fsq Table 2 vs bundled training logs
-- Values scaled by 10^4 to exact integers.

structure FsqFacts where
  paperRegLossE4 : Int
  logRegLossE4 : Int
  paperRegFidE4 : Int
  logRegFidE4 : Int
  paperTaFidE4 : Int
  logTaFidE4 : Int
  tolE4 : Int
  hPRL : paperRegLossE4 = 2102
  hLRL : logRegLossE4 = 684125874
  hPRF : paperRegFidE4 = 73720
  hLRF : logRegFidE4 = 1329
  hPTF : paperTaFidE4 = 62840
  hLTF : logTaFidE4 = 1172
  hTol : tolE4 = 10000

theorem phase1_premises_satisfiable : Nonempty FsqFacts := by
  refine ⟨{
    paperRegLossE4 := 2102
    logRegLossE4 := 684125874
    paperRegFidE4 := 73720
    logRegFidE4 := 1329
    paperTaFidE4 := 62840
    logTaFidE4 := 1172
    tolE4 := 10000
    hPRL := rfl
    hLRL := rfl
    hPRF := rfl
    hLRF := rfl
    hPTF := rfl
    hLTF := rfl
    hTol := rfl
  }⟩

theorem phase2_claim_incompatible (f : FsqFacts) :
    ¬ ((f.logRegLossE4 - f.paperRegLossE4 ≤ f.tolE4 ∧ f.paperRegLossE4 - f.logRegLossE4 ≤ f.tolE4)
       ∨ (f.paperRegFidE4 - f.logRegFidE4 ≤ f.tolE4 ∧ f.logRegFidE4 - f.paperRegFidE4 ≤ f.tolE4)
       ∨ (f.paperTaFidE4 - f.logTaFidE4 ≤ f.tolE4 ∧ f.logTaFidE4 - f.paperTaFidE4 ≤ f.tolE4)) := by
  have h1 := f.hPRL
  have h2 := f.hLRL
  have h3 := f.hPRF
  have h4 := f.hLRF
  have h5 := f.hPTF
  have h6 := f.hLTF
  have h7 := f.hTol
  omega

#print axioms phase1_premises_satisfiable
#print axioms phase2_claim_incompatible
