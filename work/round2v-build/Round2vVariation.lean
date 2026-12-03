import Round2tPanelFlow
import Round2rDerivativeRows

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow
open TransitionNodes

def jacAlong (x : ProfilePoint) (s : ℝ) : StateOperator := fderiv ℝ baseField (trajectory s x)
def variationColumn (x h : ProfilePoint) (s : ℝ) := fderiv ℝ (trajectory s) x h

theorem variation_column_ode (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (v : ProfilePoint) :
    variationColumn x v 0=v ∧ solvesOn (fun t w => jacAlong x t w) (variationColumn x v) 0 (1/4) := by
  obtain ⟨_,V,zero,d,dv⟩ := last_four_regular i hx
  have eqn (t : ℝ) (ht : t∈Icc 0 (1/4:ℝ)) : variationColumn x v t=V t v := by
    unfold variationColumn
    rw [(d t ht).fderiv]
  refine ⟨by rw [eqn 0 (by constructor <;> norm_num),zero]; rfl,?_⟩
  intro t ht
  rw [eqn t ht]
  exact (dv v t ht).congr (fun s hs => eqn s hs) (eqn t ht)

theorem variation_column_panel (i : Fin 4) {x : ProfilePoint}
    (hx : ‖x-center (tailNode i)‖≤(radius (tailNode i):ℝ)) (v : ProfilePoint)
    {a h L ε δ : ℝ} (ha : 0≤a) (hend : a+h≤1/4) (p dp : ℝ → ProfilePoint)
    (hd : ∀ s∈Icc 0 h, HasDerivWithinAt p (dp s) (Icc 0 h) s)
    (bound : ∀ s∈Icc 0 h, ‖jacAlong x (a+s)‖≤L)
    (ini : ‖variationColumn x v a-p 0‖≤δ)
    (resid : ∀ s∈Icc 0 h, ‖dp s-jacAlong x (a+s) (p s)‖≤ε)
    {s : ℝ} (hs : s∈Icc 0 h) :
    ‖variationColumn x v (a+s)-p s‖ ≤ gronwallBound δ L ε s := by
  let u t := variationColumn x v (a+t)
  let e t := u t-p t
  have mem : MapsTo (fun t => a+t) (Icc 0 h) (Icc 0 (1/4:ℝ)) :=
    fun t ht => ⟨add_nonneg ha ht.1,(add_le_add_left ht.2 a).trans hend⟩
  have de (t : ℝ) (ht : t∈Icc 0 h) :
      HasDerivWithinAt e (jacAlong x (a+t) (u t)-dp t) (Icc 0 h) t := by
    have d := ((variation_column_ode i hx v).2 _ (mem ht)).scomp t
      (((hasDerivAt_id t).const_add a).hasDerivWithinAt) mem
    apply HasDerivWithinAt.sub _ (hd t ht)
    simpa only [Function.comp_def,id_eq,one_smul] using d
  have est (t : ℝ) (ht : t∈Icc 0 h) :
      ‖jacAlong x (a+t) (u t)-dp t‖ ≤ L*‖e t‖+ε := by
    let A:=jacAlong x (a+t)
    have d:=dist_triangle (A (u t)) (A (p t)) (dp t)
    rw [dist_eq_norm,dist_eq_norm,dist_eq_norm,←A.map_sub,norm_sub_rev (A (p t))] at d
    exact d.trans (add_le_add ((A.le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (bound t ht) (norm_nonneg _))) (resid t ht))
  have start : ‖e 0‖≤δ := by simpa only [e,u,add_zero] using ini
  simpa only [sub_zero] using (norm_le_gronwallBound_of_norm_deriv_right_le
    (fun t ht => (de t ht).continuousWithinAt)
    (fun t ht => (de t (Ico_subset_Icc_self ht)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht))
    start (fun t ht => est t (Ico_subset_Icc_self ht)) s hs)

end HopfSpec.VolumeFlow

namespace HopfSpec.MixedReport
open VolumeFlow PhysicalMatching

theorem four_endpoint_column (i l : Fin 4) (x : ProfilePoint) :
    fderiv ℝ (physicalEndpoints (fourArc i)) x (axis l) = variationColumn x (axis l) (1/4) := by
  have h : ¬(fourArc i).val<672 := by change ¬672+i.val<672; omega
  simp only [physicalEndpoints,if_neg h,variationColumn]

#print axioms VolumeFlow.variation_column_ode
#print axioms VolumeFlow.variation_column_panel
#print axioms four_endpoint_column
end HopfSpec.MixedReport
