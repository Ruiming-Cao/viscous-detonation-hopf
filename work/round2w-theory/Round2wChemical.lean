import Round2sColdComparison

noncomputable section
open Set Metric Polynomial
namespace HopfSpec.VolumeFlow.Warm
open private ignition_glue in PhaseTube.ignition_lip_base

private def g (T : ℝ) := (T-ignitionTemp)/leftParam
private def moment (n : ℕ) (T : ℝ) := (g T)⁻¹^n * expNegInvGlue (g T)

def chemRate (T : ℝ) := rate leftParam * ignition leftParam T
def chemSlope (T : ℝ) := (rate leftParam / leftParam) * moment 2 T
private def curvature (T : ℝ) := (rate leftParam/leftParam^2)*(moment 4 T-2*moment 3 T)

private theorem gd (T : ℝ) : HasDerivAt g (1/leftParam) T := by
  exact ((hasDerivAt_id T).sub_const ignitionTemp).div_const leftParam

theorem chemRate_hasDerivAt (T : ℝ) : HasDerivAt chemRate (chemSlope T) T := by
  have d : HasDerivAt expNegInvGlue ((g T)⁻¹^2*expNegInvGlue (g T)) (g T) := by
    simpa using expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul 1 (g T)
  have h := ((d.comp T (gd T)).const_mul (rate leftParam))
  have e : chemRate = fun t => rate leftParam * (expNegInvGlue ∘ g) t :=
    funext fun t => congrArg (rate leftParam * ·) (ignition_glue t)
  rw [e]
  convert h using 1; simp [chemSlope,moment]; ring

private theorem slope_deriv (T : ℝ) : HasDerivAt chemSlope (curvature T) T := by
  have d := expNegInvGlue.hasDerivAt_polynomial_eval_inv_mul ((X : ℝ[X])^2) (g T)
  simp only [eval_pow,eval_X,eval_mul,eval_sub,derivative_pow,derivative_X,one_mul,
    Nat.reduceSub,pow_one,eval_natCast,mul_one] at d
  have h := ((d.comp T (gd T)).const_mul (rate leftParam/leftParam))
  change HasDerivAt (fun t => (rate leftParam/leftParam)*((g t)⁻¹^2*expNegInvGlue (g t))) _ _
  convert h using 1; simp [curvature,moment]; ring

private theorem gain : |rate leftParam|≤10 := by
  have m:=LeftArc.calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at m
  exact abs_le.mpr ⟨by linarith only [m.1],by linarith only [m.2]⟩

private theorem far (n : ℕ) (hn : n≤9) {u : ℝ} (hu : 9≤u) :
    u^n*Real.exp (-u) ≤ (9:ℝ)^n/7500 := by
  let v := (u-9)/9
  have vv : 0≤v := by dsimp [v]; linarith
  have h : u ≤ 9*Real.exp v := by
    have a:=Real.add_one_le_exp v; dsimp [v] at a; linarith only [a]
  have g1 := mul_le_mul_of_nonneg_right
    (pow_le_pow_left₀ (by linarith only [hu]) h n) (Real.exp_nonneg (-u))
  rw [mul_pow,←Real.exp_nat_mul,mul_assoc,←Real.exp_add] at g1
  have he : (n:ℝ)*v + -u ≤ -9 := by
    have h9 : (n:ℝ) ≤ 9 := by exact_mod_cast hn
    have b:=mul_le_mul_of_nonneg_right h9 vv
    dsimp [v] at b ⊢
    linarith only [b]
  have chk : expCheck (NonemptyInterval.pure 1) (igInterval (27/10) 3) 1 6=true := by decide +kernel
  have b := (expCheck_sound chk (x:= ((1:ℚ):ℝ)) ⟨le_rfl,le_rfl⟩).1
  norm_num [igInterval] at b
  have exp9 : (7500:ℝ) ≤ Real.exp 9 := by
    have p:=pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 27/10) b 9
    rw [←Real.exp_nat_mul] at p; norm_num at p ⊢; linarith only [p]
  have ez : Real.exp (-9) ≤ 1/7500 := by rw [Real.exp_neg,←one_div]; exact one_div_le_one_div_of_le (by norm_num) exp9
  exact g1.trans (by simpa only [one_div,div_eq_mul_inv,one_mul] using
    mul_le_mul_of_nonneg_left ((Real.exp_le_exp.mpr he).trans ez) (show (0:ℝ)≤9^n by positivity))

private theorem small_moment {T : ℝ} (h : T≤8/25) (n : ℕ) (hn : n≤9) :
    |moment n T| ≤ (9:ℝ)^n/7500 := by
  by_cases hg : g T ≤ 0
  · simp only [moment,expNegInvGlue.zero_of_nonpos hg,mul_zero,abs_zero]; positivity
  have p : 0 < g T := lt_of_not_ge hg
  have t : 9≤(g T)⁻¹ := by
    rw [←one_div,le_div_iff₀ p]
    dsimp [g,leftParam,ignitionTemp]
    linarith only [h]
  simp only [moment,expNegInvGlue,if_neg hg,abs_of_nonneg (mul_nonneg
    (pow_nonneg (inv_nonneg.mpr p.le) _) (Real.exp_nonneg _))]
  exact far n hn t

theorem chemRate_bound {T : ℝ} (h : T≤8/25) : |chemRate T|≤1/500 := by
  have a := small_moment h 0 (by decide)
  simp only [moment,pow_zero,one_mul] at a
  rw [chemRate,ignition_glue,abs_mul]
  exact (mul_le_mul gain a (abs_nonneg _) (by norm_num)).trans (by norm_num)

theorem chemSlope_bound {T : ℝ} (h : T≤8/25) : |chemSlope T|≤1/20 := by
  have a:=small_moment h 2 (by decide)
  rw [chemSlope,abs_mul,abs_div]
  have c : |rate leftParam| / |leftParam| ≤ 4 := by
    apply (div_le_iff₀ (by norm_num [leftParam])).mpr
    exact gain.trans (by norm_num [leftParam,abs_of_pos])
  exact (mul_le_mul c a (abs_nonneg _) (by norm_num)).trans (by norm_num)

private theorem curv_bound {T : ℝ} (h : T≤8/25) : |curvature T|≤2 := by
  have a:=small_moment h 4 (by decide)
  have b:=small_moment h 3 (by decide)
  have m := abs_sub (moment 4 T) (2*moment 3 T)
  rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at m
  rw [curvature,abs_mul,abs_div]
  have c : |rate leftParam| / |leftParam^2| ≤ 8/5 := by
    apply (div_le_iff₀ (by norm_num [leftParam])).mpr
    exact gain.trans (by norm_num [leftParam,abs_of_pos])
  have f : |moment 4 T-2*moment 3 T|≤(9:ℝ)^4/7500+2*9^3/7500 := by linarith only [a,b,m]
  exact (mul_le_mul c f (abs_nonneg _) (by norm_num)).trans (by norm_num)

theorem chemRate_lip {s t : ℝ} (hs : s≤8/25) (ht : t≤8/25) :
    |chemRate s-chemRate t|≤(1/20)*|s-t| := by
  simpa only [Real.norm_eq_abs] using (convex_Iic (8/25:ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x _ => (chemRate_hasDerivAt x).hasDerivWithinAt) (fun _ hx => chemSlope_bound hx) ht hs

theorem chemSlope_lip {s t : ℝ} (hs : s≤8/25) (ht : t≤8/25) :
    |chemSlope s-chemSlope t|≤2*|s-t| := by
  simpa only [Real.norm_eq_abs] using (convex_Iic (8/25:ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
    (fun x _ => (slope_deriv x).hasDerivWithinAt) (fun _ hx => curv_bound hx) ht hs

#print axioms chemRate_hasDerivAt
#print axioms chemRate_bound
#print axioms chemSlope_bound
#print axioms chemRate_lip
#print axioms chemSlope_lip
end HopfSpec.VolumeFlow.Warm
