import Round2adGreen
import Round2adNeighborhood
import HopfSpec.BurntTraceIncrements

noncomputable section
open Set Filter Metric
open scoped NNReal Topology BoundedContinuousFunction
namespace HopfSpec.FrozenGreen

abbrev residual (b : SaddleBlocks) (a : ℝ) := chartResidual a (b.chart burntScale_pos.ne') b.speeds
abbrev labels (p : CutoffPoint) : ProfilePoint := ![p 0,0,p 1,0]

def Represents (b : SaddleBlocks) (a : ℝ) (p : CutoffPoint) (u : Curves) : Prop :=
  ∃ w, BurntTrapped a (b.chart burntScale_pos.ne') (2*‖p‖) w ∧
    (∀ t : ℝ, u t=burntCoords (b.chart burntScale_pos.ne') w (-(max t 0))) ∧
    u 0 0=p 0 ∧ u 0 2=p 1

open Classical in
def selected (b : SaddleBlocks) (q : ℝ × CutoffPoint) : Curves :=
  if h : ∃ u, Represents b q.1 q.2 u then h.choose else 0

theorem selected_spec {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {a : ℝ} (lip : LipschitzOnWith (1/8000) (residual b a) (closedBall 0 (burntRadius/2)))
    {p : CutoffPoint} (hp : 2*‖p‖ ≤ burntRadius/2) : Represents b a p (selected b (a,p)) := by
  classical
  have base : leftParam∈Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have decay := (burnt_chart_constants (burnt_block_bounds base hm)).1
  have cap : (1/8000:ℝ≥0) ≤ Real.toNNReal (b.decay/4) := by
    apply NNReal.coe_le_coe.mp
    rw [Real.coe_toNNReal _ (by linarith only [decay])]
    change (1/8000:ℝ) ≤ b.decay/4
    linarith only [decay]
  have chart := burnt_chart_of_residual_bound a b burntScale_pos (R:=2*‖p‖)
    (LipschitzOnWith.of_dist_le_mul fun x hx y hy =>
      ((lip.mono (closedBall_subset_closedBall hp)).dist_le_mul x hx y hy).trans
        (mul_le_mul_of_nonneg_right (NNReal.coe_le_coe.mpr cap) dist_nonneg))
  obtain ⟨w,i0,i2,hw,_⟩ := chart.2 p le_rfl
  let X (t : ℝ) := burntCoords (b.chart burntScale_pos.ne') w (-t)
  have cc : ContinuousOn X (Ici (0:ℝ)) := fun t ht =>
    (reversed_modal_eqn (b:=b) hw ht).continuousWithinAt
  let u : Curves := BoundedContinuousFunction.ofNormedAddCommGroup (fun t : ℝ => X (max t 0))
    (cc.comp_continuous (continuous_id.max continuous_const) (fun t=>le_max_right t 0))
    (2*‖p‖) (fun t => (hw _ (neg_nonpos.mpr (le_max_right t 0))).2)
  have rep : Represents b a p u := ⟨w,hw,fun _ => rfl,by simpa [u,X,burntCoords] using i0,
    by simpa [u,X,burntCoords] using i2⟩
  have he : ∃ u, Represents b a p u := ⟨u,rep⟩
  simpa only [selected,dif_pos he] using he.choose_spec

theorem selected_near {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : 2*‖p‖ < burntRadius/2) :
    ∀ᶠ q : ℝ × CutoffPoint in 𝓝 (leftParam,p), Represents b q.1 q.2 (selected b q) := by
  have c : Continuous (fun q : ℝ × CutoffPoint => 2*‖q.2‖) := by fun_prop
  have near : ∀ᶠ q : ℝ × CutoffPoint in 𝓝 (leftParam,p), 2*‖q.2‖ < burntRadius/2 :=
    c.continuousAt (Iio_mem_nhds hp)
  filter_upwards [near,(continuous_fst.tendsto (leftParam,p)).eventually (frozen_half_ball hm)]
    with q hq lip using selected_spec hm lip hq.le

theorem represented_norm {b a p u} (hu : Represents b a p u) : ‖u‖≤2*‖p‖ := by
  obtain ⟨w,hw,eqn,_⟩ := hu
  apply (BoundedContinuousFunction.norm_le (by positivity)).mpr
  intro t
  rw [eqn]
  exact (hw _ (neg_nonpos.mpr (le_max_right t 0))).2

theorem represented_solver {b a p u} (hu : Represents b a p u)
    {M : ℝ≥0} (gap : ∀ i, 0 < |(-b.speeds) i| ∧ 1 ≤ M*|(-b.speeds) i|)
    (f : Curves) (force : ∀ t≥0, f t= -residual b a (u t)) :
    u=solver (-b.speeds) M gap (labels p,f) := by
  obtain ⟨w,hw,eqn,i0,i2⟩ := hu
  have e (s : ℝ) (hs : 0≤s) : u s=burntCoords (b.chart burntScale_pos.ne') w (-s) := by
    simpa only [max_eq_left hs] using eqn s
  have d (s : ℝ) (hs : 0≤s) (i : Fin 4) : HasDerivWithinAt (fun t => u t i)
      ((-b.speeds) i * u s i+f s i) (Ici 0) s := by
    rw [force s hs,e s hs]
    have orig := (ContinuousLinearMap.proj i : ProfilePoint →L[ℝ] ℝ).hasFDerivAt.comp_hasDerivWithinAt s
      (reversed_modal_eqn (b:=b) hw hs)
    convert orig.congr_of_mem (f₁:=fun t=>u t i) (fun t ht => congrFun (e t ht) i) hs using 1
    change -(b.speeds i)*_ + -_ = -(_*_+_)
    ring
  have ini (i : Fin 4) (hi : (-b.speeds) i < 0) : u 0 i=labels p i := by
    fin_cases i
    · exact i0
    · change -b.gn<0 at hi; linarith only [hi,b.gn_neg]
    · exact i2
    · change -b.rn<0 at hi; linarith only [hi,b.rn_neg]
  apply BoundedContinuousFunction.ext
  intro t
  have pos := solver_unique (-b.speeds) M gap (labels p) f u ‖u‖
    (fun s _ => u.norm_coe_le_norm s) d ini (le_max_right t 0)
  have flat : u t=u (max t 0) := by rw [eqn t,eqn (max t 0),max_eq_left (le_max_right t 0)]
  rw [flat,pos]
  funext i
  simp only [solver_apply,max_eq_left (le_max_right t 0)]

#print axioms selected_spec
#print axioms represented_norm
#print axioms represented_solver
end HopfSpec.FrozenGreen
