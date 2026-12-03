import Round2nTaylor

noncomputable section
namespace HopfSpec.TailAssembly
open Round2jChain Round2hTaylor PhysicalMatching TransitionNodes

/-- The center and the variational flow may use independent grids on the same quarter. -/
structure CenterData (N : ℕ) where
  cOrder : Fin (N+1) → ℕ
  cTable : Fin (N+1) → Fin 2 → Table
  cState : Fin (N+1) → ℕ → Box

structure CenterChecks {N : ℕ} (i : Fin 256) (h : ℚ) (d : CenterData N) : Prop where
  cStart : ∀ k : Fin 4,
      (d.cState 0 0 k).fst ≤ raw (arc i).castSucc k ∧
      raw (arc i).castSucc k ≤ (d.cState 0 0 k).snd
  cLink (s : Fin N) : ∀ k : Fin 4,
      d.cState s.castSucc 3 k=d.cState s.succ 0 k
  cReport : ∀ k : Fin 4,
      MixedReport.central i k false ≤ (d.cState (Fin.last N) 3 k).fst-raw (arc i).succ k ∧
      (d.cState (Fin.last N) 3 k).snd-raw (arc i).succ k ≤ MixedReport.central i k true
  cInlet (s : Fin (N+1)) : inlet (d.cTable s 0)=d.cState s 0
  cTube (s : Fin (N+1)) : tubeCheck physical (d.cTable s 0) (d.cTable s 1) h=true
  cEnd (s : Fin (N+1)) : endCheck (d.cTable s 0) (d.cTable s 1) (d.cState s 3) (d.cOrder s)=true
  cp (s) : check physical (d.cTable s 0) h 16 64 (d.cOrder s)=true
  ct (s) : check physical (d.cTable s 1) h 16 64 (d.cOrder s+1)=true

theorem center {N : ℕ} (i : Fin 256) {h : ℚ} (hh : 0<(h:ℝ))
    (width : ((N:ℝ)+1)*(h:ℝ)=1/4) (d : CenterData N) (g : CenterChecks i h d) :
    MixedReport.centerAt i := by
  apply center_report i hh width (fun s => d.cState s 0) (fun s => d.cState s 3)
  · intro k
    obtain ⟨a,b⟩ := g.cStart k
    exact ⟨(Rat.cast_le (K:=ℝ)).mpr a,(Rat.cast_le (K:=ℝ)).mpr b⟩
  · intro s x hx k
    rw [←g.cLink s k]
    exact hx k
  · intro s
    have step := certified_passage physical_valid hh (g.cp s) (g.ct s) (g.cTube s) (g.cEnd s)
    simpa only [g.cInlet] using step
  · exact g.cReport


structure VariationData (N : ℕ) where
  vOrder : Fin (N+1) → ℕ
  table : Fin (N+1) → Fin 2 → Table
  dir : Fin (N+1) → Fin 2 → Fin 4 → Table
  state : Fin (N+1) → ℕ → Box
  columns : Fin (N+1) → ℕ → Fin 4 → Box

structure VariationChecks {N : ℕ} (i : Fin 256) (h : ℚ) (d : VariationData N) : Prop where
  vStart : ∀ k : Fin 4,
      (d.state 0 0 k).fst ≤ raw (arc i).castSucc k-radius (arc i).castSucc ∧
      raw (arc i).castSucc k+radius (arc i).castSucc ≤ (d.state 0 0 k).snd
  idStart : ∀ j k : Fin 4,
      (d.columns 0 0 j k).fst ≤ (if j=k then 1 else 0 : ℚ) ∧
      (if j=k then 1 else 0 : ℚ) ≤ (d.columns 0 0 j k).snd
  vLink (s : Fin N) : ∀ k : Fin 4,
      d.state s.castSucc 3 k=d.state s.succ 0 k
  dLink (s : Fin N) : ∀ j k : Fin 4,
      d.columns s.castSucc 3 j k=d.columns s.succ 0 j k
  dReport : ∀ k j : Fin 4,
      MixedReport.tangent i k j false ≤ (d.columns (Fin.last N) 3 j k).fst-rawBlock (arc i) k j ∧
      (d.columns (Fin.last N) 3 j k).snd-rawBlock (arc i) k j ≤ MixedReport.tangent i k j true
  inlet_state (s : Fin (N+1)) : inlet (d.table s 0)=d.state s 0
  inlet_columns (s : Fin (N+1)) (j : Fin 4) : inlet (d.dir s 0 j)=d.columns s 0 j
  strict (s : Fin (N+1)) :
      strictJetCheck (d.table s 0) (d.table s 1) (d.dir s 0) (d.dir s 1)=true
  end_state (s : Fin (N+1)) :
      endCheck (d.table s 0) (d.table s 1) (d.state s 3) (d.vOrder s)=true
  end_columns (s : Fin (N+1)) (j : Fin 4) :
      endCheck (d.dir s 0 j) (d.dir s 1 j) (d.columns s 3 j) (d.vOrder s)=true
  vp (s) : dualCheck physical (d.table s 0) (d.dir s 0) h 16 64 (d.vOrder s)=true
  vt (s) : dualCheck physical (d.table s 1) (d.dir s 1) h 16 64 (d.vOrder s+1)=true

theorem variation {N : ℕ} (i : Fin 256) {h : ℚ} (hh : 0<(h:ℝ))
    (width : ((N:ℝ)+1)*(h:ℝ)=1/4) (d : VariationData N) (g : VariationChecks i h d) :
    MixedReport.derivativeAt i := by
  apply derivative_report i width (fun s => d.state s 0) (fun s => d.state s 3)
    (fun s => d.columns s 0) (fun s => d.columns s 3)
  · exact g.vStart
  · exact g.idStart
  · intro s x hx k
    rw [←g.vLink s k]
    exact hx k
  · intro s j x hx k
    rw [←g.dLink s j k]
    exact hx k
  · intro s
    have step := jetPass_of_tables i s hh width physical_valid (g.vp s) (g.vt s)
      (g.strict s) (g.end_state s) (g.end_columns s)
    simpa only [g.inlet_state,g.inlet_columns] using step
  · exact g.dReport


#print axioms center
#print axioms variation
end HopfSpec.TailAssembly
