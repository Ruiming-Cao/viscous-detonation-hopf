import Round2abFamily
import HopfSpec.TailBlock

noncomputable section
open Set
namespace HopfSpec.ParamModes

/-- On the full target interval the mode selection realizes actual trapped paths.
The supplied base graph is retained as a function on its entire declared domain. -/
theorem exact_tail_family {b : SaddleBlocks} {X₀ : ℝ → CutoffPoint → ProfilePoint}
    (base : ExactTailCoordinates leftParam b X₀) :
    ∃ X : ℝ → ℝ → CutoffPoint → ProfilePoint, X leftParam=X₀ ∧
      ∀ a ∈ Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (X a) := by
  classical
  have atParam (a : ℝ) (ha : a ∈ Icc leftParam rightParam) :
      ∃ Y, ExactTailCoordinates a (physicalBlocks a) Y := by
    obtain ⟨c,Y,h,_⟩ := tail_linearization ha
    rw [physicalBlocks_eq ((by norm_num [leftParam] : 0<leftParam).trans_le ha.1) h.1]
    exact ⟨Y,h⟩
  let X (a : ℝ) := if a=leftParam then X₀ else
    if ha : a ∈ Icc leftParam rightParam then (atParam a ha).choose else X₀
  refine ⟨X,by simp [X],?_⟩
  intro a ha
  by_cases eq : a=leftParam
  · subst a
    simpa [X,physicalBlocks_eq (by norm_num [leftParam] : 0<leftParam) base.1] using base
  · simpa only [X,if_neg eq,dif_pos ha] using (atParam a ha).choose_spec

/-- At admissible labels all exact choices have the same modal value, throughout the past. -/
theorem exact_tail_unique {a : ℝ} (ha : a ∈ Icc leftParam rightParam) {b : SaddleBlocks}
    {X Y : ℝ → CutoffPoint → ProfilePoint} (hx : ExactTailCoordinates a b X)
    (hy : ExactTailCoordinates a b Y) {p : CutoffPoint} (hp : 2*‖p‖ ≤ burntRadius)
    {t : ℝ} (ht : 0≤t) : X t p = Y t p := by
  obtain ⟨c,W,hm,_,_,unique,_⟩ := burnt_uniform_cutoff ha
  have cb := blocks_matrix_injective (hm.trans hx.1.symm)
  subst c
  let label : {p : CutoffPoint // 2*‖p‖ ≤ burntRadius} := ⟨p,hp⟩
  have pin {Z : ℝ → CutoffPoint → ProfilePoint} (hz : ExactTailCoordinates a b Z) :
      Z t p = burntCoords (b.chart burntScale_pos.ne') (W label) (-t) := by
    obtain ⟨⟨w,hw,hz'⟩,hg,hr⟩ := hz.2 p hp
    have atZero := hz' 0
    rw [neg_zero] at atZero
    have eq := unique label w hw (by rw [atZero]; exact hg) (by rw [atZero]; exact hr)
    rw [← hz' t]
    exact congrArg (fun x => (b.chart burntScale_pos.ne').symm (x-burntPoint)) (eq (neg_nonpos.mpr ht))
  exact (pin hx).trans (pin hy).symm

end HopfSpec.ParamModes
