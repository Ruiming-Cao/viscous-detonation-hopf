import QuadraticPicardBox
import QuadraticTaylorSmooth
import HopfSpec.FiniteMatching

noncomputable section
open Set
open scoped ContDiff NNReal
namespace HopfSpec.CoarseEuler
open MovingChart MovingField

def admissible (x : ProfilePoint) := 0 < volume x ∧ 0 < gap x

/-- Existence for every initial point, including the whole closed entrance box. -/
def passage (H : ℝ) (X Y : Set ProfilePoint) : Prop :=
  ∀ x∈X, ∃ u, u 0=x ∧ solvesOn (fun _ => baseField) u 0 H ∧
    (∀ t∈Icc 0 H, admissible (u t)) ∧ u H∈Y

/-- Closed rectangles and a first-order endpoint check suffice. The MVT time
    used at the endpoint is allowed to depend on the component. -/
theorem box_passage {H : ℝ} (hh : 0<H) {a b l r c d : ProfilePoint}
    (incl : Icc a b ⊆ Icc l r) (hot : ∀ z∈Icc l r, admissible z)
    (tube : ∀ x∈Icc a b, ∀ z∈Icc l r, ∀ t∈Icc 0 H, x+t • MovingField.rhs z ∈ Icc l r)
    (exitBox : ∀ x∈Icc a b, ∀ z∈Icc l r, x+H • MovingField.rhs z ∈ Icc c d) :
    passage H (Icc a b) (Icc c d) := by
  intro x hx
  have sm (z) (hz : z∈Icc l r) := rhs_smooth (hot z hz).2
  have cont : ContinuousOn (fderiv ℝ MovingField.rhs) (Icc l r) := fun z hz =>
    ((sm z hz).fderiv_right (m:=1) (WithTop.coe_le_coe.mpr le_top)).continuousAt.continuousWithinAt
  obtain ⟨K,hK⟩ := isCompact_Icc.exists_bound_of_continuousOn cont
  obtain ⟨C,hC⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (show ContinuousOn MovingField.rhs (Icc l r) from fun z hz => (sm z hz).continuousAt.continuousWithinAt)
  have cv : Convex ℝ (Icc l r) := convex_Icc l r
  have lip := cv.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => ((sm z hz).differentiableAt (by simp)).hasFDerivAt.hasFDerivWithinAt)
    (fun z hz => (NNReal.coe_le_coe).mp ((hK z hz).trans (Real.le_coe_toNNReal K)))
  obtain ⟨u,ui,ode,inside⟩ := QuadraticPicardBox.exists_solution hh.le (incl hx) lip hC (tube x hx)
  have adm t (ht : t∈Icc 0 H) := hot _ (inside t ht)
  refine ⟨u,ui,fun t ht => ?_,adm,?_⟩
  · change HasDerivWithinAt u (baseField (u t)) (Icc 0 H) t
    rw [←rhs_physical (adm t ht).1 (adm t ht).2]
    exact ode t ht
  · have coordinate (i : Fin 4) : c i≤u H i ∧ u H i≤d i := by
      have within t (ht : t∈Icc 0 H) := hasDerivWithinAt_pi.mp (ode t ht) i
      obtain ⟨s,hs,e⟩ := exists_hasDerivAt_eq_slope (fun t => u t i) (fun t => MovingField.rhs (u t) i) hh
        (fun t ht => (within t ht).continuousWithinAt)
        (fun t ht => (within t (Ioo_subset_Icc_self ht)).hasDerivAt (Icc_mem_nhds ht.1 ht.2))
      rw [ui,sub_zero,eq_div_iff hh.ne'] at e
      have q := exitBox x hx (u s) (inside s (Ioo_subset_Icc_self hs))
      have eqn : (x+H • MovingField.rhs (u s)) i = u H i := by
        change x i+H*MovingField.rhs (u s) i=u H i
        linarith only [e]
      exact ⟨(q.1 i).trans_eq eqn,eqn.symm.trans_le (q.2 i)⟩
    exact ⟨fun i => (coordinate i).1,fun i => (coordinate i).2⟩

open private deriv_on_piece from HopfSpec.FiniteMatching

/-- Adjacent substeps of a single IVP share their actual endpoint. -/
theorem append {A B : ℝ} (ha : 0≤A) (hb : 0≤B) {X Y Z : Set ProfilePoint}
    (first : passage A X Y) (second : passage B Y Z) : passage (A+B) X Z := by
  intro x hx
  obtain ⟨u,ui,du,au,ex⟩ := first x hx
  obtain ⟨v,vi,dv,av,ey⟩ := second (u A) ex
  let w := fun t => if t≤A then u t else v (t-A)
  have left : EqOn w u (Icc 0 A) := fun t ht => if_pos ht.2
  have right : EqOn w (fun t=>v (t-A)) (Icc A (A+B)) := by
    intro t ht
    rcases ht.1.eq_or_lt with e|e
    · subst t
      simpa [w] using vi.symm
    · simp [w,not_le.mpr e]
  have localTime {t : ℝ} (ht : t∈Icc A (A+B)) : t-A ∈ Icc 0 B :=
    ⟨sub_nonneg.mpr ht.1,by linarith only [ht.2]⟩
  have shifted (t : ℝ) (ht : t∈Icc A (A+B)) :
      HasDerivWithinAt (fun t=>v (t-A)) (baseField (v (t-A))) (Icc A (A+B)) t := by
    have p := (dv _ (localTime ht)).scomp t (((hasDerivAt_id t).sub_const A).hasDerivWithinAt
      (s:=Icc A (A+B))) (fun _ hs => localTime hs)
    simpa only [one_smul,Function.comp_def,id_eq] using p
  have cover : Icc 0 A ∪ Icc A (A+B) = Icc 0 (A+B) := by
    ext t
    simp only [mem_union,mem_Icc]
    constructor
    · rintro (q|q) <;> constructor <;> linarith [q.1,q.2]
    · intro q
      exact (le_total t A).imp (fun z=>⟨q.1,z⟩) (fun z=>⟨z,q.2⟩)
  have endMem : A+B∈Icc A (A+B) := ⟨by linarith,le_rfl⟩
  refine ⟨w,(left ⟨le_rfl,ha⟩).trans ui,fun t _ => ?_,fun t ht => ?_,?_⟩
  · rw [←cover]
    exact (deriv_on_piece isClosed_Icc du left t).union (deriv_on_piece isClosed_Icc shifted right t)
  · rw [←cover] at ht
    rcases ht with h|h
    · rw [left h]; exact au _ h
    · rw [right h]; exact av _ (localTime h)
  · rw [right endMem]
    simpa using ey

/-- Finite iteration uses the full endpoint enclosure at every intermediate step. -/
theorem chain (h : ℝ) (hh : 0<h) (X : ℕ → Set ProfilePoint) (n : ℕ) (hn : 0<n)
    (step : ∀ k<n, passage h (X k) (X (k+1))) :
    passage (n*h) (X 0) (X n) := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero => simpa using step 0 (by omega)
    | succ n =>
      rw [Nat.cast_succ,add_mul,one_mul]
      apply append (by positivity) hh.le
      · exact ih (by omega) fun k hk => step k (by omega)
      · exact step _ (by omega)

#print axioms box_passage
#print axioms chain
end HopfSpec.CoarseEuler
