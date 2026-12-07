import Restart3Continuity

noncomputable section
open Filter Set Metric
open scoped Topology
open private HopfSpec.LeftFrame.row_formula from Round2nFrozenLeft
open private HopfSpec.trapped_left_limit from HopfSpec.FiniteMatching
namespace HopfSpec.LeftFrame

theorem frozenLeft_separates_on {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix=burntJacobian a) :
    SeparatesFreeKernel b frozenLeft := by
  intro x freeZero rowsZero
  let v := stableRows b x
  have lift : stableLift b v=x := stableLift_of_free_zero b freeZero
  have H := burnt_block_bounds ha hm
  have gas : (frozenLeftCoeff 0 0 : ℝ)*b.B + (frozenLeftCoeff 0 1 : ℝ)*(b.gn-b.A)<0 := by
    apply add_neg
    · exact mul_neg_of_pos_of_neg (by norm_num [frozenLeftCoeff]) (by rw [H.bEq]; norm_num)
    · exact mul_neg_of_pos_of_neg (by norm_num [frozenLeftCoeff]) (by linarith only [b.gn_neg,H.aBounds.1])
  have fuel : burntScale*((frozenLeftCoeff 1 2 : ℝ)*b.m + (frozenLeftCoeff 1 3 : ℝ)*b.rn)<0 := by
    apply mul_neg_of_pos_of_neg burntScale_pos
    exact add_neg (mul_neg_of_neg_of_pos
      (by exact_mod_cast (show frozenLeftCoeff 1 2 < 0 by decide +kernel)) b.m_pos)
      (mul_neg_of_pos_of_neg
        (by exact_mod_cast (show 0 < frozenLeftCoeff 1 3 by decide +kernel)) b.rn_neg)
  have row (i : Fin 2) := HopfSpec.LeftFrame.row_formula b v i
  have eqn (i : Fin 2) := (row i).symm.trans (by rw [lift,rowsZero]; rfl : frozenLeft (stableLift b v) i=0)
  have second := eqn 1
  simp only [show (frozenLeftCoeff 1 0 : ℝ)=0 by norm_num [frozenLeftCoeff],
    show (frozenLeftCoeff 1 1 : ℝ)=0 by norm_num [frozenLeftCoeff],zero_mul,zero_add] at second
  have sv : v 1=0 := (mul_eq_zero.mp second).resolve_left fuel.ne
  have first := eqn 0
  rw [sv,mul_zero,add_zero] at first
  have gv : v 0=0 := (mul_eq_zero.mp first).resolve_left gas.ne
  have zero : v=0 := by ext j; fin_cases j <;> assumption
  rw [←lift,zero,map_zero]


theorem match_left_tail {a : ℝ} (ha : a ∈ Icc leftParam rightParam) {b X}
    (hx : ExactTailCoordinates a b X) {x : ProfilePoint}
    (size : 2*‖free b x‖ ≤ burntRadius) (zero : graphRows b X frozenLeft x=0) :
    let p := free b x
    x=(b.chart burntScale_pos.ne') (X 0 p) ∧
    X 0 p 0=p 0 ∧ X 0 p 2=p 1 ∧
    ∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
      w 0=burntPoint+x ∧ Tendsto w atBot (𝓝 burntPoint) ∧
      ∀ t, burntCoords (b.chart burntScale_pos.ne') w (-t)=X t p := by
  let p := free b x
  let e := b.chart burntScale_pos.ne'
  obtain ⟨⟨w,hw,coord⟩,i0,i2⟩ := hx.2 p size
  have at0 : burntCoords e w 0=X 0 p := by simpa only [neg_zero] using coord 0
  have label : free b (trace b X p)=p := by
    change (ContinuousLinearMap.pi ![ContinuousLinearMap.proj 0,ContinuousLinearMap.proj 2]
      : ProfilePoint →L[ℝ] CutoffPoint) (e.symm (e (X 0 p)))=p
    rw [e.symm_apply_apply]
    ext i
    fin_cases i
    · exact i0
    · exact i2
  have endpoint : x = trace b X p := sub_eq_zero.mp
    (frozenLeft_separates_on ha hx.1 _ (by rw [map_sub,label]; exact sub_self p) zero)
  have delta : w 0-burntPoint=x := by
    change e.symm (w 0-burntPoint)=X 0 p at at0
    rw [endpoint]
    exact e.apply_symm_apply (w 0-burntPoint) ▸ congrArg e at0
  refine ⟨endpoint,i0,i2,w,hw,?_,?_,coord⟩
  · rw [←delta]; abel
  · exact HopfSpec.trapped_left_limit ha hx.1 hw size ((congrFun at0 0).trans i0) ((congrFun at0 2).trans i2)

end HopfSpec.LeftFrame
namespace HopfSpec.MixedReport.Parametric
open LeftFrame ParamModes

private theorem path_label_small {X₀ : TailPath} {g : ℝ → RowArray} {z : RowArray}
    (fr : Frame baseBlocks X₀) (hz : z ∈ closedBall 0 1) (init : g leftParam=z)
    (cg : ContinuousAt g leftParam) :
    ∀ᶠ a in 𝓝 leftParam, 2*‖free (physicalBlocks a) (nodes (g a) 0)‖ ≤ burntRadius := by
  have tiny := base_label_margin (z:=z) fr hz
  have tol := tiny.trans (show burntRadius/5 < burntRadius/2 by norm_num [burntRadius])
  have ev := (path_label_cont init cg).norm.eventually (Iio_mem_nhds tol)
  apply ev.mono
  intro a h
  change ‖free (physicalBlocks a) (nodes (g a) 0)‖ < burntRadius/2 at h
  rw [mul_comm 2]
  exact ((lt_div_iff₀ (by norm_num : (0:ℝ)<2)).mp h).le

def MatchedLeft (a : ℝ) (X : TailPath) (x : ProfilePoint) : Prop :=
  let b := physicalBlocks a
  let p := free b x
  2*‖p‖ ≤ burntRadius ∧ x=(b.chart burntScale_pos.ne') (X 0 p) ∧
    X 0 p 0=p 0 ∧ X 0 p 2=p 1 ∧
    ∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
      w 0=burntPoint+x ∧ Tendsto w atBot (𝓝 burntPoint) ∧
      ∀ t, burntCoords (b.chart burntScale_pos.ne') w (-t)=X t p

theorem branch_left_tail {X : ℝ → TailPath} {g : ℝ → RowArray} {z : RowArray}
    (fr : Frame baseBlocks (X leftParam)) (hz : z ∈ closedBall 0 1)
    (exactX : ∀ a∈Icc leftParam rightParam, ExactTailCoordinates a (physicalBlocks a) (X a))
    (init : g leftParam=z) (cg : ContinuousAt g leftParam)
    (root : ∀ᶠ a in 𝓝 leftParam, systemConditions (physicalBlocks a) (X a)
      (recenteredEndpoints (paramEndpoints a)) (g a)) :
    ∀ᶠ a in 𝓝 leftParam, a ∈ Icc leftParam rightParam →
      MatchedLeft a (X a) (nodes (g a) 0) := by
  have sm := path_label_small fr hz init cg
  filter_upwards [sm,root] with a size sol
  intro ha
  refine ⟨size,?_⟩
  exact match_left_tail (b:=physicalBlocks a) (X:=X a) (x:=nodes (g a) 0) ha (exactX a ha) size sol.1

#print axioms branch_left_tail
end HopfSpec.MixedReport.Parametric
