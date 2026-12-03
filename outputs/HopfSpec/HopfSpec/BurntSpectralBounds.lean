import HopfSpec.BurntTail

noncomputable section
open Set MeasureTheory Metric
open scoped Topology Interval NNReal
namespace HopfSpec

/-- Integrating pointwise bounds uses mathlib's intervalIntegral.integral_mono_on.
The normalization is the frozen half-length definition in Model.lean. -/
theorem calibrated_rate_bounds {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    1/20 ≤ rate a ∧ rate a ≤ 2250 := by
  have ha0 : 0 ≤ a := (by norm_num [leftParam] : 0 ≤ leftParam).trans ha.1
  have ha3 : a ≤ 3 := ha.2
  let T := zndTemperature
  let f := fun z : ℝ => Real.exp (a/(T z-ignitionTemp))/z
  have gap z (hz : z ∈ Icc (1/2:ℝ) 1) : 3/10 ≤ T z-ignitionTemp := by
    obtain ⟨hl,hu⟩ := strongBranch_volume_bounds (show z ∈ Icc (0:ℝ) 1 from ⟨by linarith [hz.1],hz.2⟩)
    dsimp [T,zndTemperature,ignitionTemp,gammaG,freshEnergy]
    nlinarith only [hl,hu,mul_nonneg (sub_nonneg.mpr hl.le) (show 0 ≤ 1 - zndVolume z - 1/12 by linarith)]
  have hI : (1/2:ℝ) ≤ 1 := by norm_num
  have cont : ContinuousOn f (Icc (1/2:ℝ) 1) := by
    have ce : ContinuousOn (fun z => a/(T z-ignitionTemp)) (Icc (1/2:ℝ) 1) :=
      continuousOn_const.div (continuous_zndTemperature.continuousOn.sub continuousOn_const)
        (fun z hz => (show 0 < T z-ignitionTemp by linarith [gap z hz]).ne')
    exact (Real.continuous_exp.comp_continuousOn ce).div continuousOn_id
      (fun z hz => (show 0 < z by linarith [hz.1]).ne')
  have fi := cont.intervalIntegrable_of_Icc hI (μ := volume)
  let J : QInterval := ⟨(0,22500),by decide⟩
  have exp10 : Real.exp 10 ≤ 22500 := (expCheck_sound (I := NonemptyInterval.pure 10)
    (J := J) (m := 10) (n := 8) (by decide +kernel) (x := (10:ℝ)) ⟨by norm_num,by norm_num⟩).2
  have fb z (hz : z ∈ Icc (1/2:ℝ) 1) : 1 ≤ f z ∧ f z ≤ 45000 := by
    have hd : 0 < T z-ignitionTemp := by linarith [gap z hz]
    have hz0 : 0 < z := by linarith [hz.1]
    have lo := Real.one_le_exp (div_nonneg ha0 hd.le)
    have up := (Real.exp_le_exp.mpr (show a/(T z-ignitionTemp) ≤ 10 from
      (div_le_iff₀ hd).mpr (by linarith [gap z hz]))).trans exp10
    exact ⟨(le_div_iff₀ hz0).mpr (by linarith only [lo,hz.2]),
      (div_le_iff₀ hz0).mpr (by linarith only [up,hz.1])⟩
  have eq : rate a = (∫ z in (1/2:ℝ)..1, f z)/10 := by
    unfold rate
    congr 1
    apply intervalIntegral.integral_congr
    intro z hz
    rw [uIcc_of_le hI] at hz
    have hd : ignitionTemp < T z := by linarith [gap z hz]
    simp [f,T,ignition,if_pos hd,neg_div,Real.exp_neg,div_eq_mul_inv,mul_comm]
  have lo := intervalIntegral.integral_mono_on hI (intervalIntegrable_const (c := (1:ℝ))) fi (fun z hz => (fb z hz).1)
  have up := intervalIntegral.integral_mono_on hI fi (intervalIntegrable_const (c := (45000:ℝ))) (fun z hz => (fb z hz).2)
  rw [intervalIntegral.integral_const] at lo up
  rw [eq]
  simp only [smul_eq_mul] at lo up
  constructor <;> linarith

/-- Coefficient and root enclosures for either block decomposition of the actual Jacobian. -/
structure BurntBlockBounds (b : SaddleBlocks) : Prop where
  aBounds : 9 ≤ b.A ∧ b.A ≤ 11
  bEq : b.B = -4
  hBound : |b.H| ≤ 4
  mBounds : 1 ≤ b.m ∧ b.m ≤ 2
  gasPlus : 1 ≤ b.gp ∧ b.gp ≤ 30
  gasMinus : -30 ≤ b.gn ∧ b.gn ≤ -1
  fuelPlus : 1/1000 ≤ b.rp ∧ b.rp ≤ 20
  fuelMinus : -25 ≤ b.rn ∧ b.rn ≤ -1

theorem burnt_block_bounds {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hmatrix : b.matrix = burntJacobian a) : BurntBlockBounds b := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  have sq : (1:ℝ) ≤ 20*V^2 ∧ 20*V^2 ≤ 2 := by
    constructor
    · nlinarith only [sq_nonneg (V-1/4),v.1]
    · nlinarith only [mul_nonneg (show 0 ≤ 27/100-V by linarith [v.2]) (show 0 ≤ 27/100+V by linarith [v.1])]
  have entries (i j : Fin 4) := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M i j) hmatrix
  have eA := entries 0 0
  have eB := entries 0 1
  have eC := entries 1 0
  have eD := entries 1 1
  have eH := entries 1 2
  have em := entries 2 3
  have ek := entries 3 2
  change b.A = (1-2*V+gammaG*freshEnergy)/diffusivity at eA
  change b.B = -gammaG/diffusivity at eB
  change b.C = V*(V-1-gammaG*freshEnergy)/diffusivity at eC
  change b.D = -V/diffusivity at eD
  change b.H = -V*heat/diffusivity at eH
  change b.m = V^2/diffusivity at em
  change b.k = rate a*ignition a (zndTemperature 0) at ek
  norm_num [gammaG,freshEnergy,diffusivity,heat] at eA eB eC eD eH em
  have A : 9 ≤ b.A ∧ b.A ≤ 11 := by constructor <;> linarith only [eA,v.1,v.2]
  have D : -6 ≤ b.D ∧ b.D ≤ -5 := by constructor <;> linarith only [eD,v.1,v.2]
  have C : -5 ≤ b.C ∧ b.C ≤ -3 := by constructor <;> nlinarith only [eC,v.1,v.2,sq.1,sq.2]
  have H : |b.H| ≤ 4 := by rw [abs_le]; constructor <;> linarith only [eH,v.1,v.2]
  have m : 1 ≤ b.m ∧ b.m ≤ 2 := by constructor <;> linarith only [em,sq.1,sq.2]
  have k : 1/640 ≤ b.k ∧ b.k ≤ 150 := by
    have r := calibrated_rate_bounds ha
    have f := burntIgnition_certified ha
    rw [ek]
    constructor
    · nlinarith only [mul_le_mul r.1 f.1 (by norm_num) (by linarith [r.1])]
    · nlinarith only [mul_le_mul r.2 f.2 (by linarith [f.1]) (by norm_num)]
  have pg (t : ℝ) : (t-b.gp)*(t-b.gn)=(t-b.A)*(t-b.D)+4*b.C := by
    rw [show (t-b.gp)*(t-b.gn)=t*t-t*(b.gp+b.gn)+b.gp*b.gn by ring,b.gas_sum,b.gas_prod,eB]; ring
  have gg : 1 ≤ b.gp ∧ b.gp ≤ 30 ∧ -30 ≤ b.gn ∧ b.gn ≤ -1 := by
    have d := mul_le_mul_of_nonneg_left D.1 (show 0 ≤ b.A by linarith [A.1])
    have u := mul_le_mul_of_nonneg_left D.2 (show 0 ≤ b.A by linarith [A.1])
    have h1 : (1-b.gp)*(1-b.gn) < 0 := by nlinarith only [pg 1,A.1,A.2,D.1,D.2,C.2,u]
    have h2 : (30-b.gp)*(30-b.gn) > 0 := by nlinarith only [pg 30,A.1,A.2,D.1,D.2,C.1,d]
    have h3 : (-30-b.gp)*(-30-b.gn) > 0 := by nlinarith only [pg (-30),A.1,A.2,D.1,D.2,C.1,d]
    have h4 : (-1-b.gp)*(-1-b.gn) < 0 := by nlinarith only [pg (-1),A.1,A.2,D.1,D.2,C.2,u]
    exact ⟨by by_contra! h; exact (not_lt_of_ge (mul_nonneg (by linarith) (by linarith [b.gn_neg]))) h1,
      by by_contra! h; exact (not_lt_of_ge (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [b.gn_neg]))) h2,
      by by_contra! h; exact (not_lt_of_ge (mul_nonpos_of_nonpos_of_nonneg (by linarith [b.gp_pos]) (by linarith))) h3,
      by by_contra! h; exact (not_lt_of_ge (mul_nonneg_of_nonpos_of_nonpos (by linarith [b.gp_pos]) (by linarith))) h4⟩
  have pc (t : ℝ) : (t-b.rp)*(t-b.rn)=t^2+b.m*t-b.m*b.k := by
    linear_combination -t*b.chem_sum+b.chem_prod
  have prod := mul_le_mul_of_nonneg_left k.1 b.m_pos.le
  have prod' := mul_le_mul m.2 k.2 (by linarith [k.1]) (by norm_num)
  have h1 : (1/1000-b.rp)*(1/1000-b.rn)<0 := by nlinarith only [pc (1/1000),prod,m.1]
  have h2 : (20-b.rp)*(20-b.rn)>0 := by nlinarith only [pc 20,prod',m.1]
  have rp : 1/1000 ≤ b.rp := by
    by_contra! h
    exact (not_lt_of_ge (mul_nonneg (by linarith) (by linarith [b.rn_neg]))) h1
  have rp' : b.rp ≤ 20 := by
    by_contra! h
    exact (not_lt_of_ge (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith [b.rn_neg]))) h2
  exact ⟨A,eB,H,m,⟨gg.1,gg.2.1⟩,gg.2.2,⟨rp,rp'⟩,
    ⟨by linarith only [b.chem_sum,rp',m.2],by linarith only [b.chem_sum,rp,m.1]⟩⟩

end HopfSpec
