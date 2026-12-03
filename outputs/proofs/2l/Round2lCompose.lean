import Round2lArcData
import Round2jChain

noncomputable section
namespace HopfSpec.Round2lCertified
open Round2jChain Round2lArc Round2hTaylor PhysicalMatching TransitionNodes

structure Geometry (i : Fin 12) : Prop where
  cStart : ∀ k : Fin 4,
      (cState i 0 0 k).fst ≤ raw (arc (index12 i)).castSucc k ∧
      raw (arc (index12 i)).castSucc k ≤ (cState i 0 0 k).snd
  vStart : ∀ k : Fin 4,
      (state i 0 0 k).fst ≤ raw (arc (index12 i)).castSucc k-radius (arc (index12 i)).castSucc ∧
      raw (arc (index12 i)).castSucc k+radius (arc (index12 i)).castSucc ≤ (state i 0 0 k).snd
  idStart : ∀ j k : Fin 4,
      (columns i 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
      (if j=k then 1 else 0 : ℚ) ≤ (columns i 0 0 j k).snd
  cLink (s : Fin 7) : ∀ k : Fin 4,
      cState i s.castSucc 3 k=cState i s.succ 0 k
  vLink (s : Fin 7) : ∀ k : Fin 4,
      state i s.castSucc 3 k=state i s.succ 0 k
  dLink (s : Fin 7) : ∀ j k : Fin 4,
      columns i s.castSucc 3 j k=columns i s.succ 0 j k
  cReport : ∀ k : Fin 4,
      MixedReport.central (index12 i) k false ≤ (cState i 7 3 k).fst-raw (arc (index12 i)).succ k ∧
      (cState i 7 3 k).snd-raw (arc (index12 i)).succ k ≤ MixedReport.central (index12 i) k true
  dReport : ∀ k j : Fin 4,
      MixedReport.tangent (index12 i) k j false ≤ (columns i 7 3 j k).fst-rawBlock (arc (index12 i)) k j ∧
      (columns i 7 3 j k).snd-rawBlock (arc (index12 i)) k j ≤ MixedReport.tangent (index12 i) k j true
  cInlet (s : Fin 8) : inlet (cTable i s 0)=cState i s 0
  cTube (s : Fin 8) : tubeCheck physical (cTable i s 0) (cTable i s 1) (1/32)=true
  cEnd (s : Fin 8) : endCheck (cTable i s 0) (cTable i s 1) (cState i s 3) (cOrder i-1)=true
  inlet_state (s : Fin 8) : inlet (table i s 0)=state i s 0
  inlet_columns (s : Fin 8) (j : Fin 4) : inlet (dir i s 0 j)=columns i s 0 j
  strict (s : Fin 8) :
      strictJetCheck (table i s 0) (table i s 1) (dir i s 0) (dir i s 1)=true
  end_state (s : Fin 8) :
      endCheck (table i s 0) (table i s 1) (state i s 3) 11=true
  end_columns (s : Fin 8) (j : Fin 4) :
      endCheck (dir i s 0 j) (dir i s 1 j) (columns i s 3 j) 11=true

theorem center_of_checks (i : Fin 12) (g : Geometry i)
    (point : ∀ s,check physical (cTable i s 0) (1/32) 16 64 (cOrder i-1)=true)
    (tube : ∀ s,check physical (cTable i s 1) (1/32) 16 64 (cOrder i)=true) : MixedReport.centerAt (index12 i) := by
  apply center_report (N:=7) (h:=1/32) (index12 i) (by norm_num) (by norm_num)
    (fun s=>cState i s 0) (fun s=>cState i s 3)
  · intro k
    obtain ⟨a,b⟩ := g.cStart k
    exact ⟨(Rat.cast_le (K:=ℝ)).mpr a,(Rat.cast_le (K:=ℝ)).mpr b⟩
  · intro s x hx k
    rw [←g.cLink s k]
    exact hx k
  · intro s
    have back : cOrder i-1+1=cOrder i := by by_cases he : i=0 <;> simp [cOrder,he]
    have ht : check physical (cTable i s 1) (1/32) 16 64 (cOrder i-1+1)=true := back ▸ tube s
    have p := certified_passage physical_valid (by norm_num : 0<(↑(1/32:ℚ):ℝ))
      (point s) ht (g.cTube s) (g.cEnd s)
    simpa only [g.cInlet,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using p
  · exact g.cReport

theorem derivative_of_checks (i : Fin 12) (g : Geometry i)
    (point : ∀ s,dualCheck physical (table i s 0) (dir i s 0) (1/32) 16 64 11=true)
    (tube : ∀ s,dualCheck physical (table i s 1) (dir i s 1) (1/32) 16 64 12=true) :
    MixedReport.derivativeAt (index12 i) := by
  apply derivative_report (N:=7) (h:=1/32) (index12 i) (by norm_num)
    (fun s=>state i s 0) (fun s=>state i s 3) (fun s=>columns i s 0) (fun s=>columns i s 3)
  · exact g.vStart
  · exact g.idStart
  · intro s x hx k
    rw [←g.vLink s k]
    exact hx k
  · intro s j x hx k
    rw [←g.dLink s j k]
    exact hx k
  · intro s
    have p := jetPass_of_tables (N:=7) (index12 i) s (by norm_num : 0<(↑(1/32:ℚ):ℝ))
      (by norm_num) physical_valid (point s) (tube s) (g.strict s) (g.end_state s) (g.end_columns s)
    simpa only [g.inlet_state,g.inlet_columns,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using p
  · exact g.dReport

#print axioms center_of_checks
#print axioms derivative_of_checks
end HopfSpec.Round2lCertified
