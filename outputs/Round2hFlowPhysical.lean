import Round2hFlowTube

noncomputable section
open Set Metric Filter
open scoped Topology NNReal ContDiff
namespace HopfSpec.PhysicalFlow

private theorem quarterTime {s : ℝ} (hs : s∈unitSegment) : (1/4)*s∈Icc 0 (1/4:ℝ) := by
  constructor <;> linarith only [hs.1,hs.2]
private theorem unitTime {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) : 4*t∈unitSegment := by
  constructor <;> linarith only [ht.1,ht.2]

private theorem rescale {u du : ℝ → ProfilePoint}
    (hd : ∀ s∈unitSegment, HasDerivWithinAt u ((1/4:ℝ) • du s) unitSegment s)
    {t : ℝ} (ht : t∈Icc 0 (1/4:ℝ)) :
    HasDerivWithinAt (fun s => u (4*s)) (du (4*t)) (Icc 0 (1/4)) t := by
  have d := (hd _ (unitTime ht)).scomp t ((hasDerivAt_id t).const_mul 4).hasDerivWithinAt
    (fun _ h => unitTime h)
  simpa only [Function.comp_def,id_eq,mul_one,smul_smul,show (4:ℝ)*(1/4)=1 by norm_num,one_smul] using d

/-- Every physical quarter that stays in the open positive-volume, hot domain has a
whole neighborhood of genuine solutions. The same canonical time map has an ambient
Fréchet derivative, given by the first variational equation on the closed quarter. -/
theorem open_derivative {x : ProfilePoint} (ex : ∃ u, Valid x u) :
    (∀ᶠ y in 𝓝 x, Valid y (fun t => trajectory t y)) ∧
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t∈Icc 0 (1/4), HasFDerivAt (trajectory t) (V t) x) ∧
      ∀ h, solvesOn (fun t v => fderiv ℝ baseField (trajectory t x) v) (fun t => V t h) 0 (1/4) := by
  let c s := trajectory ((1/4)*s) x
  have val := trajectory_valid ex
  have dc : solvesOn (fun _ => scaledField) c 0 1 := by
    intro s hs
    have d := (val.2.1 _ (quarterTime hs)).scomp s ((hasDerivAt_id s).const_mul (1/4)).hasDerivWithinAt
      (fun _ h => quarterTime h)
    simpa only [c,Function.comp_def,id_eq,mul_one] using d
  have ac s (hs : s∈unitSegment) := val.2.2 _ (quarterTime hs)
  have cc : ContinuousOn c unitSegment := fun s hs => (dc s hs).continuousWithinAt
  obtain ⟨S,K,H,R,kr,hr,cv,hot,df,bd,lip,tube⟩ := regular_tube cc ac
  obtain ⟨U,V,ini,sz,sol,v0,der,dv⟩ := moving_differential kr hr cv df bd lip cc tube
  let p (y : ProfilePoint) (t : ℝ) := c (4*t)+U (4*t) (y-x)
  have small : ∀ᶠ y : ProfilePoint in 𝓝 x, Real.exp K*‖y-x‖<R := by
    exact (show Continuous (fun y : ProfilePoint => Real.exp K*‖y-x‖) by fun_prop).continuousAt
      (Iio_mem_nhds (by simpa using hr : Real.exp K*‖x-x‖<R))
  have valid y (hy : Real.exp K*‖y-x‖<R) : Valid y (p y) := by
    refine ⟨?_,?_,fun t ht => hot _ (tube _ (unitTime ht) _ ((sz _ (unitTime ht) _).trans hy.le))⟩
    · simp [p,c,ini,val.1]
    · intro t ht
      apply rescale (u:=fun s => c s+U s (y-x)) (du:=fun s => baseField (c s+U s (y-x))) _ ht
      intro s hs
      have d := (dc s hs).add (sol (y-x) hy.le s hs)
      simpa only [add_sub_cancel,add_sub_cancel_left,add_sub_cancel_right] using d
  refine ⟨small.mono (fun y hy => trajectory_valid ⟨_,valid y hy⟩),fun t => V (4*t),
    by simpa using v0,?_,?_⟩
  · intro t ht
    have e : trajectory t =ᶠ[𝓝 x] (fun y => p y t) :=
      small.mono (fun y hy => trajectory_of_solution (valid y hy) ht)
    have shift := (hasFDerivAt_id (𝕜:=ℝ) x).sub_const x
    have d := (show HasFDerivAt (U (4*t)) (V (4*t)) (x-x) by simpa using der _ (unitTime ht)).comp (f := fun y => y-x) x shift
    apply HasFDerivAt.congr_of_eventuallyEq _ e
    simpa only [p,Function.comp_def,id_eq,ContinuousLinearMap.comp_id] using (d.const_add (c (4*t)))
  · intro h t ht
    have e : trajectory t x=c (4*t) := by simp [c,← mul_assoc]
    change HasDerivWithinAt (fun t => V (4*t) h) (fderiv ℝ baseField (trajectory t x) (V (4*t) h)) _ t
    rw [e]
    apply rescale (u:=fun s => V s h) (du:=fun s => fderiv ℝ baseField (c s) (V s h)) _ ht
    intro s hs
    have a := ac s hs
    have sm := (field_hot_smooth leftParam (show 0<(burntPoint+c s) 0 from a.1)
      (show ignitionTemp<(burntPoint+c s) 1 from sub_pos.mp a.2)).comp (c s) (contDiffAt_const.add contDiffAt_id)
    have d : DifferentiableAt ℝ baseField (c s) := sm.differentiableAt (by norm_num)
    have ee : fderiv ℝ scaledField (c s) = (1/4:ℝ) • fderiv ℝ baseField (c s) := fderiv_const_smul d _
    have de := dv h s hs
    dsimp only at de
    rw [ee] at de
    exact de

theorem all_quarters_derivative (i : Fin 672) {x : ProfilePoint}
    (hx : ‖x-TransitionMatching.archivedCenters (CoarseEuler.entrance672 i)‖≤
      (FrozenMatching.nodeWeight (CoarseEuler.entrance672 i):ℝ)) :
    (∀ᶠ y in 𝓝 x, Valid y (fun t => trajectory t y)) ∧
    ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
      (∀ t∈Icc 0 (1/4), HasFDerivAt (trajectory t) (V t) x) ∧
      ∀ h, solvesOn (fun t v => fderiv ℝ baseField (trajectory t x) v) (fun t => V t h) 0 (1/4) := by
  obtain ⟨u,iu,du,au,_⟩ := CoarseEuler.all_672_quarters i hx
  exact open_derivative ⟨u,iu,du,au⟩

#print axioms all_quarters_derivative
end HopfSpec.PhysicalFlow


