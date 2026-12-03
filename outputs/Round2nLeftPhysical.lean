import Round2nFrozenLeft
import Round2nMinimum
import Round2mSpecies
import HopfSpec.FreshPhysical

noncomputable section
open Set Filter Metric Topology
namespace HopfSpec.LeftFrame

private theorem left_decay_estimates {W : ℝ → ProfilePoint}
    (dec : ∀ L ≥ 0, dist (W (-168-L)) burntPoint ≤ (4/10^21)*Real.exp (-L/2000)) :
    Tendsto W atBot (𝓝 burntPoint) ∧ ∀ t ≤ -168,
      0 < W t 0 ∧ ignitionTemp < W t 1 ∧ W t 2 < 1 := by
  have est t (ht : t ≤ -168) :
      dist (W t) burntPoint ≤ (4/10^21)*Real.exp ((t+168)/2000) := by
    have h := dec (-168-t) (by linarith only [ht])
    rw [show -(168:ℝ)-(-168-t)=t by ring,show -(-168-t)/2000=(t+168)/2000 by ring] at h
    exact h
  constructor
  · apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg)
      ((eventually_le_atBot (-(168:ℝ))).mono fun t ht => est t ht)
    have e : Tendsto (fun t : ℝ => (1/2000)*t) atBot atBot :=
      (tendsto_const_mul_atBot_of_pos (by norm_num : (0:ℝ)<1/2000)).2 tendsto_id
    have h := (Real.tendsto_exp_atBot.comp e).const_mul ((4/10^21)*Real.exp (168/2000))
    simp only [mul_zero] at h
    convert h using 1
    funext t
    simp only [Function.comp_apply]
    rw [show (t+168)/2000=168/2000+(1/2000)*t by ring,Real.exp_add,mul_assoc]
  · intro t ht
    have bound := (est t ht).trans (mul_le_mul_of_nonneg_left
      (Real.exp_le_one_iff.mpr (by linarith only [ht])) (by norm_num))
    rw [mul_one,dist_eq_norm] at bound
    have component (j : Fin 4) : |W t j-burntPoint j| ≤ 4/10^21 :=
      (norm_le_pi_norm (W t-burntPoint) j).trans bound
    have v := (abs_le.mp (component 0)).1
    have e := (abs_le.mp (component 1)).1
    have z := (abs_le.mp (component 2)).2
    change -(4/10^21) ≤ W t 0-zndVolume 0 at v
    change -(4/10^21) ≤ W t 1-zndTemperature 0 at e
    change W t 2-0 ≤ 4/10^21 at z
    exact ⟨by linarith only [v,burntVolume_certified.1],
      by unfold ignitionTemp; linarith only [e,burntTemperature_certified.1],by linarith only [z]⟩



/-- A zero of the two left boundary equations gives an admissible stationary
solution on the open burnt half-line, with its prescribed finite endpoint. -/
theorem frozenLeft_physical {b X} (fr : Frame b X) {z : MixedReport.RowArray}
    (hz : z ∈ closedBall 0 1)
    (zero : graphRows b X frozenLeft (MixedReport.nodes z 0) = 0) :
    ∃ W : ℝ → ProfilePoint, W (-168)=burntPoint+MixedReport.nodes z 0 ∧
      (∀ t≤-168, HasDerivWithinAt W (profileField leftParam (W t)) (Iic (-168)) t) ∧
      (∀ L≥0, dist (W (-168-L)) burntPoint ≤ (4/10^21)*Real.exp (-L/2000)) ∧
      Tendsto W atBot (𝓝 burntPoint) ∧ Tendsto (fun t => W t 2) atBot (𝓝 0) ∧
      (∀ t≤-168, admissible (liftProfilePoint (W t)) ∧ ignitionTemp < W t 1 ∧ W t 2 < 1) ∧
      ∀ t < -168, rhs leftParam (fun s => liftProfilePoint (W s)) t = 0 := by
  obtain ⟨W,head,ode,dec⟩ := frozenLeft_decay fr hz zero
  obtain ⟨lim,hot⟩ := left_decay_estimates dec
  have limZ : Tendsto (fun t => W t 2) atBot (𝓝 0) :=
    ((continuous_apply 2).continuousAt.tendsto.comp lim)
  have continuousW : ContinuousOn W (Iic (-168)) := fun t ht => (ode t ht).continuousWithinAt
  have endZ : 0 ≤ W (-168) 2 := by
    rw [head]
    change 0 ≤ 0 + MixedReport.nodes z 0 2
    simpa using (MixedReport.first_node_species hz).1.le
  let A (t : ℝ) := (W t 0)^2/diffusivity
  have species : ∀ t≤-168, 0 ≤ W t 2 := by
    apply LeftTailMinimum.nonneg (a:=A) (j:=fun t => W t 3)
      ((continuous_apply 2).comp_continuousOn continuousW)
      ((continuous_apply 3).comp_continuousOn continuousW) limZ endZ
    · intro t ht
      have d := hasDerivAt_pi.mp ((ode t ht.le).hasDerivAt (Iic_mem_nhds ht)) 2
      rw [profileField_eq_components leftParam (hot t ht.le).1.ne'] at d
      change HasDerivAt (fun s => W s 2) ((W t 0)^2*W t 3/diffusivity) t at d
      simpa only [A,div_mul_eq_mul_div] using d
    · intro t ht
      exact div_pos (sq_pos_of_pos (hot t ht.le).1) (by norm_num [diffusivity])
    · intro t ht neg fuelFlux
      have d := hasDerivAt_pi.mp ((ode t ht.le).hasDerivAt (Iic_mem_nhds ht)) 3
      rw [profileField_eq_components leftParam (hot t ht.le).1.ne'] at d
      change HasDerivAt (fun s => W s 3)
        (rate leftParam*ignition leftParam (W t 1)*W t 2-(W t 0)^2*W t 3/diffusivity) t at d
      rw [fuelFlux,mul_zero,zero_div,sub_zero] at d
      refine ⟨_,mul_neg_of_pos_of_neg (mul_pos (rate_pos (by norm_num [leftParam])) ?_) neg,d⟩
      rw [ignition,if_pos (hot t ht.le).2.1]
      exact Real.exp_pos _
  refine ⟨W,head,ode,dec,lim,limZ,?_,?_⟩
  · intro t ht
    obtain ⟨v,e,zMax⟩ := hot t ht
    refine ⟨⟨v,?_,species t ht,zMax.le⟩,e,zMax⟩
    have energy : internal (liftProfilePoint (W t)) = W t 1 := by simp [internal,liftProfilePoint]
    rw [energy]
    exact (by norm_num [ignitionTemp] : 0 < ignitionTemp).trans e
  · intro t ht
    apply profileField_stationary (l:=t-1) (r:=-168)
    · intro s hs
      exact (ode s hs.2).mono fun _ inInterval => inInterval.2
    · exact fun s hs => (hot s hs.2.le).1
    · exact ⟨by linarith only,ht⟩

#print axioms frozenLeft_physical
end HopfSpec.LeftFrame
