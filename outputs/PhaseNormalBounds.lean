import FixedPhaseRight

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.PhaseNormal
open FixedPhaseRight

structure Band (w : ProfilePoint) : Prop where
  volume : 3/5 ≤ w 0 ∧ w 0 ≤ 1
  energy : |w 1-freshEnergy| ≤ 1/4
  fuel : |w 2| ≤ 11/10
  flux : |w 3| ≤ 7/100
  balance : |w 2+w 3-1| ≤ 1/1000

def Envelope (w : ProfilePoint) (t : ℝ) : Prop :=
  (w 1-ignitionTemp) * (8+104*t) ≤ 25/12 ∧ w 1-ignitionTemp ≤ 1/4

private theorem exp_lower (n : ℕ) : (27/10:ℝ)^n ≤ Real.exp n := by
  have chk : expCheck (NonemptyInterval.pure 1) (igInterval (27/10) 3) 1 6=true := by decide +kernel
  have e := (expCheck_sound chk (x := ((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).1
  have e1 : (27/10:ℝ) ≤ Real.exp 1 := by simpa [igInterval] using e
  simpa using pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 27/10) e1 n

private theorem weighted_rates {e t : ℝ}
    (env : (e-ignitionTemp)*(8+104*t) ≤ 25/12) (cap : e-ignitionTemp ≤ 1/4) :
    (11/10*|deriv (ignition leftParam) e| + |ignition leftParam e|)*Real.exp (104*t) ≤
      (11/10)*(144/(5/2))/(27/10)^10 + 1/(27/10)^9 := by
  by_cases hot : ignitionTemp < e
  · let x := leftParam/(e-ignitionTemp)
    have hp := sub_pos.mpr hot
    have ten : 10 ≤ x := by
      apply (le_div_iff₀ hp).2; unfold leftParam; linarith
    have wt : 8+104*t ≤ 5/6*x := by
      dsimp [x]; rw [← mul_div_assoc]; apply (le_div_iff₀ hp).2
      unfold leftParam; linarith only [env, mul_comm (e-ignitionTemp) (8+104*t)]
    have eqf : ignition leftParam =ᶠ[𝓝 e] fun v => Real.exp (-leftParam/(v-ignitionTemp)) := by
      filter_upwards [Ioi_mem_nhds hot] with v hv using if_pos hv
    have di := (((hasDerivAt_const e (-leftParam)).div ((hasDerivAt_id e).sub_const ignitionTemp)
      (ne_of_gt hp)).exp.congr_of_eventuallyEq eqf).deriv
    have ids : deriv (ignition leftParam) e = Real.exp (-x)*(x^2/leftParam) := by
      rw [di]; dsimp [x]; rw [neg_div]; unfold leftParam; field_simp; ring
    have eqe : ignition leftParam e = Real.exp (-x) := by rw [eqf.eq_of_nhds]; simp [x,neg_div]
    have lin : x/12 ≤ Real.exp (x/12-1) := by linarith only [Real.add_one_le_exp (x/12-1)]
    have sqb := pow_le_pow_left₀ (by linarith : 0 ≤ x/12) lin 2
    rw [pow_two (Real.exp _),← Real.exp_add] at sqb
    have poly : x^2 ≤ 144*Real.exp ((x/12-1)+(x/12-1)) := by nlinarith only [sqb]
    have decay (n : ℕ) {y : ℝ} (hy : y ≤ -(n:ℝ)) : Real.exp y ≤ 1/(27/10:ℝ)^n := by
      apply (Real.exp_le_exp.mpr hy).trans
      rw [Real.exp_neg,←one_div]; exact one_div_le_one_div_of_le (by positivity) (exp_lower n)
    have e0 : Real.exp (-x)*Real.exp (104*t) ≤ 1/(27/10:ℝ)^9 := by
      rw [← Real.exp_add]; apply decay 9; norm_num; linarith
    have e2 : x^2*(Real.exp (-x)*Real.exp (104*t)) ≤ 144/(27/10:ℝ)^10 := by
      calc
        _ ≤ (144*Real.exp ((x/12-1)+(x/12-1)))*(Real.exp (-x)*Real.exp (104*t)) :=
          mul_le_mul_of_nonneg_right poly (by positivity)
        _ = 144*Real.exp (((x/12-1)+(x/12-1))+(-x+104*t)) := by simp [Real.exp_add]; ring
        _ ≤ _ := by simpa [div_eq_mul_inv] using
                       mul_le_mul_of_nonneg_left (decay 10 (y := ((x/12-1)+(x/12-1))+(-x+104*t))
                         (by norm_num; linarith)) (by norm_num : (0:ℝ) ≤ 144)
    rw [ids,eqe,abs_of_nonneg (by unfold leftParam; positivity),abs_of_pos (Real.exp_pos _)]
    unfold leftParam; linarith only [e0,e2]
  · have z : ignition leftParam e=0 := if_neg hot
    have mn : IsLocalMin (ignition leftParam) e := by
      apply Eventually.of_forall; intro x; rw [z]; unfold ignition; split <;> positivity
    rw [mn.deriv_eq_zero,z]; norm_num

theorem source_decay {w : ProfilePoint} (band : Band w) {t : ℝ} (env : Envelope w t)
    (h : ProfilePoint) :
    |FixedPhaseRight.source w h| ≤ (39/100)*Real.exp (-(104*t))*‖h‖ := by
  have hr : |rate leftParam|≤120 := abs_le.mpr ⟨by linarith only [(calibrated_rate_bounds (a := leftParam)
    ⟨le_rfl,by norm_num [leftParam,rightParam]⟩).1],base_rate_upper⟩
  have wr := weighted_rates env.1 env.2
  have er : (11/10*|deriv (ignition leftParam) (w 1)|+|ignition leftParam (w 1)|) ≤
      (39/100/120)*Real.exp (-(104*t)) := by
    rw [Real.exp_neg,← div_eq_mul_inv]; apply (le_div_iff₀ (Real.exp_pos _)).2
    exact wr.trans (by norm_num)
  have pr (i : Fin 4) : |h i|≤‖h‖ := norm_le_pi_norm h i
  have sub : |deriv (ignition leftParam) (w 1)*h 1*w 2 + ignition leftParam (w 1)*h 2| ≤
      (11/10*|deriv (ignition leftParam) (w 1)|+|ignition leftParam (w 1)|)*‖h‖ := by
    apply (abs_add_le ..).trans
    simp only [abs_mul]
    calc
      _ ≤ |deriv (ignition leftParam) (w 1)| *‖h‖*(11/10) + |ignition leftParam (w 1)| *‖h‖ := by
        gcongr <;> first | exact band.fuel | exact pr _
      _ = _ := by ring
  unfold FixedPhaseRight.source; rw [abs_mul]
  exact (mul_le_mul hr (sub.trans (mul_le_mul_of_nonneg_right er (norm_nonneg _))) (abs_nonneg _)
    (by norm_num)).trans_eq (by ring)

private theorem jac_rows {w : ProfilePoint} (hv : 0 < w 0) (h : ProfilePoint) :
    let y := fderiv ℝ (profileField leftParam) w h
    y 0 = -20*((2*w 0-1-gammaG*freshEnergy)*h 0+gammaG*h 1) ∧
    y 1 = 20*(h 0*gasEnergy (w 0) (w 1) (w 2) (w 3) +
      w 0*((w 0-1-gammaG*freshEnergy)*h 0-h 1-heat*(h 2+h 3))) ∧
    y 2 = 20*(2*w 0*h 0*w 3+(w 0)^2*h 3) ∧ y 2+y 3=FixedPhaseRight.source w h := by
  let l := fun t : ℝ => w+t • h
  have hc : l 0=w := by simp [l]
  have axis : HasDerivAt l h 0 := by simpa [l] using ((hasDerivAt_id (0:ℝ)).smul_const h).const_add w
  have d := hasDerivAt_pi.mp axis
  have sm := (ig_profile_smooth (a := leftParam) (by norm_num [leftParam]) hv).differentiableAt (by norm_num)
  have df := hasDerivAt_pi.mp (sm.hasFDerivAt.comp_hasDerivAt_of_eq 0 axis hc.symm)
  have eqv : ∀ᶠ t in 𝓝 (0:ℝ), 0 < l t 0 := (d 0).continuousAt (Ioi_mem_nhds (hc ▸ hv : 0 < l 0 0))
  have dm := (((d 0).mul ((d 0).sub_const 1)).add (((d 1).sub ((d 0).const_mul freshEnergy)).const_mul gammaG)).neg.div_const diffusivity
  have de := ((d 0).mul ((((((d 0).sub_const 1).pow 2).div_const 2).sub ((d 1).sub_const freshEnergy)).sub
    (((d 0).sub_const 1).const_mul (gammaG*freshEnergy)) |>.sub ((((d 2).add (d 3)).sub_const 1).const_mul heat))).div_const diffusivity
  have dj := (((d 0).pow 2).mul (d 3)).div_const diffusivity
  have eqrow (i : Fin 4) := Filter.Eventually.mono eqv (fun t ht =>
    (congrFun (profileField_eq_components leftParam ht.ne') i).symm)
  refine ⟨?_,?_,?_,normal_source (by norm_num [leftParam]) w h sm⟩
  · have a := ((df 0).congr_of_eventuallyEq (eqrow 0)).unique dm
    rw [a]; simp [hc,diffusivity]; ring
  · have a := ((df 1).congr_of_eventuallyEq (eqrow 1)).unique de
    rw [a]; simp [hc,diffusivity,gasEnergy]; ring
  · have a := ((df 2).congr_of_eventuallyEq (eqrow 2)).unique dj
    rw [a]; simp [hc,diffusivity]; ring

theorem jac_action {w : ProfilePoint} (b : Band w) {t : ℝ} (ht : 0 ≤ t)
    (env : Envelope w t) (h : ProfilePoint) : ‖fderiv ℝ (profileField leftParam) w h‖ ≤ 64*‖h‖ := by
  have vo : |w 0| ≤ 1 := abs_le.mpr ⟨by linarith only [b.volume.1],b.volume.2⟩
  have x : |w 0-1| ≤ 2/5 := abs_le.mpr ⟨by linarith only [b.volume.1],by linarith only [b.volume.2]⟩
  have m : |2*w 0-1-gammaG*freshEnergy| ≤ 2 := by unfold gammaG freshEnergy; apply abs_le.mpr; constructor <;> linarith only [b.volume.1,b.volume.2]
  have v : |w 0-1-gammaG*freshEnergy| ≤ 42/100 := by unfold gammaG freshEnergy; apply abs_le.mpr; constructor <;> linarith only [b.volume.1,b.volume.2]
  have g : |gasEnergy (w 0) (w 1) (w 2) (w 3)| ≤ 35/100 := by
    unfold gasEnergy
    have sq : (w 0-1)^2 ≤ (2/5:ℝ)^2 := by simpa using pow_le_pow_left₀ (abs_nonneg _) x 2
    have en := abs_le.mp b.energy
    unfold freshEnergy at en
    apply abs_le.mpr; unfold gammaG freshEnergy heat; constructor <;>
      linarith only [sq, sq_nonneg (w 0-1), en.1,en.2,
        (abs_le.mp x).1,(abs_le.mp x).2,(abs_le.mp b.balance).1,(abs_le.mp b.balance).2]
  have co (i : Fin 4) : |h i|≤‖h‖ := norm_le_pi_norm h i
  have sum : |h 2+h 3| ≤ 2*‖h‖ := (abs_add_le ..).trans (by linarith only [co 2,co 3])
  have src := source_decay b env h
  have sc : |FixedPhaseRight.source w h| ≤ ‖h‖ := src.trans (by
    have z := Real.exp_le_one_iff.mpr (show -(104*t) ≤ 0 by linarith)
    simpa only [one_mul] using mul_le_mul_of_nonneg_right
      (show 39/100*Real.exp (-(104*t))≤1 by linarith only [z]) (norm_nonneg h))
  let y := fderiv ℝ (profileField leftParam) w h
  obtain ⟨r0,r1,r2,r3⟩ := jac_rows (by linarith only [b.volume.1] : 0<w 0) h
  have j : |y 2| ≤ 24*‖h‖ := by
    change |fderiv ℝ (profileField leftParam) w h 2| ≤ _
    rw [r2,abs_mul]; apply (mul_le_mul_of_nonneg_left (abs_add_le ..) (abs_nonneg _)).trans
    simp only [abs_mul,abs_pow]; norm_num
    calc
      _ ≤ 20*(2*1*‖h‖*(7/100)+1^2*‖h‖) := by gcongr <;> first | exact vo | exact co _ | exact b.flux | exact b.volume.2 | linarith only [b.volume.1]
      _ ≤ _ := by linarith only [norm_nonneg h]
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro i; fin_cases i
  · change |fderiv ℝ (profileField leftParam) w h 0| ≤ _
    rw [r0,abs_mul]; apply (mul_le_mul_of_nonneg_left (abs_add_le ..) (abs_nonneg _)).trans
    simp only [abs_mul]; rw [abs_of_neg (by norm_num : (-20:ℝ)<0),neg_neg,abs_of_pos (by norm_num [gammaG] : 0<gammaG)]
    calc
      _ ≤ 20*(2*‖h‖+gammaG*‖h‖) := by gcongr <;> first | exact m | exact co _ | norm_num [gammaG]
      _ ≤ _ := by unfold gammaG; linarith only [norm_nonneg h]
  · change |fderiv ℝ (profileField leftParam) w h 1| ≤ _
    rw [r1,abs_mul]; apply (mul_le_mul_of_nonneg_left (abs_add_le ..) (abs_nonneg _)).trans
    simp only [abs_mul]
    have ib : |(w 0-1-gammaG*freshEnergy)*h 0-h 1-heat*(h 2+h 3)| ≤
        (42/100)*‖h‖+‖h‖+heat*(2*‖h‖) := by
      apply (abs_sub ..).trans; apply add_le_add
      · apply (abs_sub ..).trans; rw [abs_mul]; gcongr <;> first | exact v | exact co _
      · rw [abs_mul,abs_of_pos (by norm_num [heat] : 0<heat)]
        exact mul_le_mul_of_nonneg_left sum (by norm_num [heat])
    rw [abs_of_pos (by norm_num : (0:ℝ)<20)]
    calc
      _ ≤ 20*(‖h‖*(35/100)+1*((42/100)*‖h‖+‖h‖+heat*(2*‖h‖))) := by
        gcongr; exact co _
      _ ≤ _ := by unfold heat; linarith only [norm_nonneg h]
  · exact j.trans (by linarith only [norm_nonneg h])
  · change |y 3| ≤ _
    have eqv : y 3=FixedPhaseRight.source w h-y 2 := by dsimp [y]; linarith only [r3]
    rw [eqv]; exact (abs_sub ..).trans (by linarith only [sc,j,norm_nonneg h])

#print axioms source_decay
#print axioms jac_action
end HopfSpec.PhaseNormal
