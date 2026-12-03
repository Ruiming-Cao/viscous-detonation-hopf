import QuadraticPicardBox
import QuadraticTaylorSmooth

noncomputable section
open Set
namespace HopfSpec.StrictTube

/-- A strict Euler enclosure traps any already given differentiable curve.
    The first exit from the open rectangle exists by compactness; its scalar
    mean-value witnesses are all strictly earlier, though generally different. -/
theorem stay {ι : Type*} [Finite ι] {H : ℝ} (hH : 0≤H)
    (y f : ι → ℝ → ℝ) (l r a b : ι → ℝ)
    (ode : ∀ i t, t∈Icc 0 H → HasDerivWithinAt (y i) (f i t) (Icc 0 H) t)
    (slopes : ∀ t∈Icc 0 H, (∀ i, l i≤y i t ∧ y i t≤r i) → ∀ i, a i≤f i t ∧ f i t≤b i)
    (margin : ∀ t∈Icc 0 H, ∀ i, l i<y i 0+t*a i ∧ y i 0+t*b i<r i) :
    ∀ t∈Icc 0 H, ∀ i, l i<y i t ∧ y i t<r i := by
  classical
  let T := Icc (0:ℝ) H
  let U : Set T := ⋂ i, {z | l i<y i z.val ∧ y i z.val<r i}
  have memU (z : T) : z∈U ↔ ∀ i, l i<y i z.val ∧ y i z.val<r i := mem_iInter
  have openU : IsOpen U := by
    apply isOpen_iInter_of_finite
    intro i
    have cont : Continuous (fun z : T => y i z.val) :=
      continuousOn_iff_continuous_restrict.mp (fun t ht => (ode i t ht).continuousWithinAt)
    exact (isOpen_lt continuous_const cont).inter (isOpen_lt cont continuous_const)
  have all (z : T) : z∈U := by
    by_contra bad
    obtain ⟨t,least⟩ := openU.isClosed_compl.isCompact.exists_isLeast
      (show (Uᶜ).Nonempty from ⟨z,bad⟩)
    have init : ∀ i, l i<y i 0 ∧ y i 0<r i := by
      simpa only [zero_mul,add_zero] using margin 0 ⟨le_rfl,hH⟩
    have ht : 0<t.val := by
      apply lt_of_le_of_ne t.property.1
      intro e
      exact least.1 ((memU t).mpr (e ▸ init))
    apply least.1
    apply (memU t).mpr
    intro i
    have sub : Icc 0 t.val ⊆ Icc 0 H := Icc_subset_Icc_right t.property.2
    obtain ⟨s,hs,eq⟩ := exists_hasDerivAt_eq_slope (y i) (f i) ht
      (fun q hq => ((ode i q (sub hq)).mono sub).continuousWithinAt)
      (fun q hq => (ode i q (sub (Ioo_subset_Icc_self hq))).hasDerivAt
        (Icc_mem_nhds hq.1 (hq.2.trans_le t.property.2)))
    let st : T := ⟨s,sub (Ioo_subset_Icc_self hs)⟩
    have earlier : st∈U := by
      by_contra outside
      exact (not_le_of_gt hs.2) (least.2 (show st∈Uᶜ from outside))
    have sl := slopes s st.property (fun j => ⟨((memU st).mp earlier j).1.le,
      ((memU st).mp earlier j).2.le⟩) i
    have m := margin t t.property i
    change f i s=(y i t.val-y i 0)/(t.val-0) at eq
    rw [sub_zero,eq_div_iff ht.ne'] at eq
    have low := mul_le_mul_of_nonneg_right sl.1 ht.le
    have high := mul_le_mul_of_nonneg_right sl.2 ht.le
    constructor <;> linarith only [m.1,m.2,eq,low,high]
  exact fun t ht => (memU ⟨t,ht⟩).mp (all _)

abbrev Index := Fin 4 ⊕ (Fin 4 × Fin 4)
/-- A matrix entry uses output component first, initial-direction column second. -/
def coordinate (v : MovingField.Variations) : Index → ℝ
  | .inl k => v.1 k
  | .inr (k,j) => v.2 j k
abbrev InBox (l r : Index→ℝ) (v : MovingField.Variations) :=
  ∀ i, l i≤coordinate v i ∧ coordinate v i≤r i

theorem variational_stay {H : ℝ} (hH : 0≤H) {y : ℝ→MovingField.Variations}
    (xL xR l r a b : Index→ℝ) (initial : InBox xL xR (y 0))
    (ode : ∀ t∈Icc 0 H, HasDerivWithinAt y (MovingField.variationalField (y t)) (Icc 0 H) t)
    (slopes : ∀ v, InBox l r v → InBox a b (MovingField.variationalField v))
    (margin : ∀ t∈Icc 0 H, ∀ i, l i<xL i+t*a i ∧ xR i+t*b i<r i) :
    ∀ t∈Icc 0 H, ∀ i, l i<coordinate (y t) i ∧ coordinate (y t) i<r i := by
  apply stay hH (fun i t=>coordinate (y t) i) (fun i t=>coordinate (MovingField.variationalField (y t)) i)
    l r a b
  · intro i t ht
    cases i with
    | inl k => exact hasDerivWithinAt_pi.mp (ode t ht).fst k
    | inr p => exact hasDerivWithinAt_pi.mp (hasDerivWithinAt_pi.mp (ode t ht).snd p.2) p.1
  · exact fun t _ h => slopes (y t) h
  · intro t ht i
    have m := margin t ht i
    have h := initial i
    exact ⟨m.1.trans_le (add_le_add_right h.1 _),(add_le_add_right h.2 _).trans_lt m.2⟩

/-- Finite coordinate tests matching interval multiplication by [0,H].
    No quantification over intermediate times occurs in the numerical premise. -/
theorem variational_stay_box {H : ℝ} (hH : 0≤H) {y : ℝ→MovingField.Variations}
    (xL xR l r a b : Index→ℝ) (initial : InBox xL xR (y 0))
    (ode : ∀ t∈Icc 0 H, HasDerivWithinAt y (MovingField.variationalField (y t)) (Icc 0 H) t)
    (slopes : ∀ v, InBox l r v → InBox a b (MovingField.variationalField v))
    (strict : ∀ i, l i<xL i+min 0 (H*a i) ∧ xR i+max 0 (H*b i)<r i) :
    ∀ t∈Icc 0 H, ∀ i, l i<coordinate (y t) i ∧ coordinate (y t) i<r i := by
  apply variational_stay hH xL xR l r a b initial ode slopes
  intro t ht i
  have low : min 0 (H*a i)≤t*a i := by
    rcases le_total 0 (a i) with hs|hs
    · exact (min_le_left ..).trans (mul_nonneg ht.1 hs)
    · exact (min_le_right ..).trans (mul_le_mul_of_nonpos_right ht.2 hs)
  have high : t*b i≤max 0 (H*b i) := by
    rcases le_total 0 (b i) with hs|hs
    · exact (mul_le_mul_of_nonneg_right ht.2 hs).trans (le_max_right ..)
    · exact (mul_nonpos_of_nonneg_of_nonpos ht.1 hs).trans (le_max_left ..)
  exact ⟨(strict i).1.trans_le (add_le_add_left low _),(add_le_add_left high _).trans_lt (strict i).2⟩

#print axioms stay
#print axioms variational_stay
#print axioms variational_stay_box
end HopfSpec.StrictTube
