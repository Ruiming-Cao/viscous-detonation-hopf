import QuadraticEulerUnique
import TransitionCombinedBatch

noncomputable section
open Set
namespace HopfSpec.CoarseEuler

/-- The incoming node for each of the quarters whose right endpoint is at most zero. -/
def entrance672 (i : Fin 672) : Fin 677 := ⟨i.val,by omega⟩

/-- Uniqueness means agreement on the prescribed closed interval, among
    solutions in the positive-volume, positive-temperature-gap chart. -/
def uniqueQuarter (x : ProfilePoint) :=
  ∃ u, u 0=x ∧ solvesOn (fun _=>baseField) u 0 (1/4) ∧
    (∀ t∈Icc 0 (1/4), admissible (u t)) ∧
    ∀ v, v 0=x → solvesOn (fun _=>baseField) v 0 (1/4) →
      (∀ t∈Icc 0 (1/4), admissible (v t)) → EqOn u v (Icc 0 (1/4))

private def later (j : Fin 256) : Fin 325 := ⟨64+j.val,by omega⟩

private theorem early_unique {x : ProfilePoint} (hx : ‖x‖≤TransitionQuarter.quarterEntry) : uniqueQuarter x := by
  obtain ⟨U,_,flow⟩ := TransitionQuarter.exists_common_flow
  have du := flow.trajectory x hx
  have domain t (ht : t∈Icc (0:ℝ) (1/4)) : admissible (U t x) := by
    have radius : ‖U t x‖≤1/1000 := by
      have gr := flow.growth x hx t ht
      unfold TransitionQuarter.quarterEntry at hx
      linarith only [gr,hx]
    have lo i := (abs_le.mp ((norm_le_pi_norm (U t x) i).trans radius)).1
    constructor
    · unfold MovingChart.volume
      linarith only [lo 0,burntVolume_certified.1]
    · unfold MovingChart.gap ignitionTemp
      linarith only [lo 1,burntTemperature_certified.1]
  exact ⟨fun s=>U s x,flow.initial x,du,domain,fun _ vi dv av =>
    physical_unique (by norm_num) du dv domain av ((flow.initial x).trans vi.symm)⟩

/-- Merge the two checked entrance conventions before applying the last
    256 quarter certificates. Each initial condition is quantified independently. -/
theorem assemble_quarters
    (tail : ∀ j : Fin 256, ∀ {x : ProfilePoint},
      ‖x-TransitionNodes.center (later j)‖≤(TransitionNodes.radius (later j):ℝ) → uniqueQuarter x)
    (i : Fin 672) {x : ProfilePoint}
    (hx : ‖x-TransitionMatching.archivedCenters (entrance672 i)‖≤
      (FrozenMatching.nodeWeight (entrance672 i):ℝ)) : uniqueQuarter x := by
  by_cases first : i.val<352
  · let j : Fin 352 := ⟨i.val,first⟩
    have id : TransitionMatching.archivedCenters (entrance672 i)=LeftArcNodes.corrected j.castSucc :=
      TransitionMatching.archived_old j.castSucc
    rw [id] at hx
    apply early_unique
    exact (FrozenMatching.left_box_entry j hx).trans (by norm_num [TransitionQuarter.quarterEntry])
  · let k : Fin 325 := ⟨i.val-352,by have := i.isLt; omega⟩
    have id : entrance672 i=TransitionNodes.globalNode k := Fin.ext (by
      change i.val=352+(i.val-352); omega)
    rw [id,TransitionMatching.archived_new] at hx
    change ‖x-TransitionNodes.center k‖≤(TransitionNodes.radius k:ℝ) at hx
    by_cases mid : i.val<416
    · have size := TransitionNodes.size102 k (by dsimp [k]; omega)
      have tri := norm_add_le (x-TransitionNodes.center k) (TransitionNodes.center k)
      rw [sub_add_cancel] at tri
      apply early_unique
      unfold TransitionQuarter.quarterEntry
      linarith only [hx,size,tri]
    · let j : Fin 256 := ⟨i.val-416,by have := i.isLt; omega⟩
      have eqn : k=later j := Fin.ext (by dsimp [k,later,j]; omega)
      exact tail j (eqn ▸ hx)

def gridPoint (n : ℕ) : ℝ := -168+(n:ℝ)/4

theorem grid_ends : gridPoint 0 = -168 ∧ gridPoint 672 = 0 := by norm_num [gridPoint]

theorem grid_step (n : ℕ) : gridPoint (n+1) = gridPoint n + 1/4 := by
  unfold gridPoint; push_cast; ring

/-- Translate the normalized quarter, including uniqueness, to its spatial interval. -/
theorem spatial_quarter {x : ProfilePoint} (ex : uniqueQuarter x) (a : ℝ) :
    ∃ u, u a=x ∧ solvesOn (fun _=>baseField) u a (a+1/4) ∧
      (∀ s∈Icc a (a+1/4), admissible (u s)) ∧
      ∀ v, v a=x → solvesOn (fun _=>baseField) v a (a+1/4) →
        (∀ s∈Icc a (a+1/4), admissible (v s)) → EqOn u v (Icc a (a+1/4)) := by
  obtain ⟨u,ui,du,au,uniq⟩ := ex
  have loc {s : ℝ} (hs : s∈Icc a (a+1/4)) : s-a∈Icc 0 (1/4) :=
    ⟨sub_nonneg.mpr hs.1,by linarith only [hs.2]⟩
  have glo {s : ℝ} (hs : s∈Icc 0 (1/4)) : s+a∈Icc a (a+1/4) :=
    ⟨by linarith only [hs.1],by linarith only [hs.2]⟩
  refine ⟨fun s=>u (s-a),by simpa only [sub_self] using ui,?_,fun _ hs=>au _ (loc hs),?_⟩
  · intro s hs
    simpa only [Function.comp_def,id_eq,one_smul] using (du _ (loc hs)).scomp s
      (((hasDerivAt_id s).sub_const a).hasDerivWithinAt (s:=Icc a (a+1/4))) (fun _ h=>loc h)
  · intro v vi dv av
    have d : solvesOn (fun _=>baseField) (fun s=>v (s+a)) 0 (1/4) := by
      intro s hs
      simpa only [Function.comp_def,id_eq,one_smul] using (dv _ (glo hs)).scomp s
        (((hasDerivAt_id s).add_const a).hasDerivWithinAt (s:=Icc 0 (1/4))) (fun _ h=>glo h)
    have same := uniq _ (by simpa only [zero_add] using vi) d (fun _ hs=>av _ (glo hs))
    intro s hs
    simpa only [sub_add_cancel] using same (loc hs)

#print axioms spatial_quarter
#print axioms assemble_quarters
end HopfSpec.CoarseEuler
