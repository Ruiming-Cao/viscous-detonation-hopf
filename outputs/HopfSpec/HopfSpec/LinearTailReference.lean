import HopfSpec.BurntUniformTail
noncomputable section
open Set Metric
namespace HopfSpec

/-- Exact linear upper triangular coupling in the scaled modal coordinates. -/
def tailCoupling (b : SaddleBlocks) : ProfilePoint →L[ℝ] ProfilePoint :=
  LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
    toFun := fun x => burntScale • b.mixing x
    map_add' := by
      intro x y
      have eqn (z : ProfilePoint) : b.mixing z =
          ![b.H/(b.gp-b.gn)*((b.m+b.rp)*z 2+(b.m+b.rn)*z 3),
            -(b.H/(b.gp-b.gn)*((b.m+b.rp)*z 2+(b.m+b.rn)*z 3)),0,0] := rfl
      rw [eqn,eqn,eqn]
      funext i
      fin_cases i <;> simp <;> ring
    map_smul' := by
      intro r x
      have eqn (z : ProfilePoint) : b.mixing z =
          ![b.H/(b.gp-b.gn)*((b.m+b.rp)*z 2+(b.m+b.rn)*z 3),
            -(b.H/(b.gp-b.gn)*((b.m+b.rp)*z 2+(b.m+b.rn)*z 3)),0,0] := rfl
      rw [eqn,eqn]
      funext i
      fin_cases i <;> simp <;> ring }

def fuelGasGain (b : SaddleBlocks) : ℝ := burntScale*(b.H/(b.gp-b.gn))*(b.m+b.rp)
def stableGasSlope (b : SaddleBlocks) : ℝ := -(fuelGasGain b)/(b.rp-b.gn)
private def forcing (b : SaddleBlocks) (t : ℝ) := -(fuelGasGain b)*Real.exp (-b.rp*t)
private def transfer (b : SaddleBlocks) (t : ℝ) := perronScalar (-b.gp) 0 (forcing b) t

/-- Linear solution at distance t toward the burned equilibrium, with the same two free cutoff
coordinates as the nonlinear tail. The integral handles coincident positive roots. -/
def linearTail (b : SaddleBlocks) (t : ℝ) : (Fin 2 → ℝ) →L[ℝ] ProfilePoint :=
  LinearMap.toContinuousLinearMap (𝕜 := ℝ) {
    toFun := fun p => ![Real.exp (-b.gp*t)*p 0 + transfer b t*p 1,
      stableGasSlope b*Real.exp (-b.rp*t)*p 1, Real.exp (-b.rp*t)*p 1,0]
    map_add' := by intro x y; funext i; fin_cases i <;> simp <;> ring
    map_smul' := by intro r x; funext i; fin_cases i <;> simp <;> ring }

theorem linearTail_initial (b : SaddleBlocks) (p : Fin 2 → ℝ) :
    linearTail b 0 p = ![p 0,stableGasSlope b*p 1,p 1,0] := by
  have ht : transfer b 0=0 := perronScalar_initial (neg_neg_of_pos b.gp_pos) _ _
  change ![_,_,_,(0:ℝ)] = _
  simp [ht]

private theorem forcing_cont (b : SaddleBlocks) : Continuous (forcing b) := by
  unfold forcing
  fun_prop

theorem linearTail_deriv (b : SaddleBlocks) (p : Fin 2 → ℝ) (t : ℝ) :
    HasDerivAt (fun u => linearTail b u p)
      (-(modalPart b.speeds (linearTail b t p)+tailCoupling b (linearTail b t p))) t := by
  have dg := (((hasDerivAt_id t).const_mul (-b.gp)).exp.mul_const (p 0))
  have dr := (((hasDerivAt_id t).const_mul (-b.rp)).exp.mul_const (p 1))
  have dt := (perronScalar_deriv (-b.gp) 0 (forcing_cont b) t).mul_const (p 1)
  have den := (sub_pos.mpr (b.gn_neg.trans b.rp_pos)).ne'
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · convert dg.add dt using 1
    change -(b.gp*(Real.exp (-b.gp*t)*p 0+transfer b t*p 1) + burntScale*(b.H/(b.gp-b.gn)*((b.m+b.rp)*(Real.exp (-b.rp*t)*p 1)+(b.m+b.rn)*0))) = _
    dsimp only [forcing,transfer,fuelGasGain,id_eq]
    ring
  · have d := dr.const_mul (stableGasSlope b)
    convert d using 1
    · funext u
      change stableGasSlope b*Real.exp (-b.rp*u)*p 1=stableGasSlope b*(Real.exp (-b.rp*u)*p 1)
      ring
    · change -(b.gn*(stableGasSlope b*Real.exp (-b.rp*t)*p 1) + burntScale*(-(b.H/(b.gp-b.gn)*((b.m+b.rp)*(Real.exp (-b.rp*t)*p 1)+(b.m+b.rn)*0)))) = _
      dsimp only [stableGasSlope,fuelGasGain,id_eq]
      have sep := (sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne'
      field_simp [den,sep]
      ring
  · convert dr using 1
    change -(b.rp*(Real.exp (-b.rp*t)*p 1)+burntScale*0) = _
    dsimp only [id_eq]; ring
  · convert hasDerivAt_const t (0:ℝ) using 1
    change -(b.rn*0+burntScale*0)=0
    ring

theorem linearTail_bounded (b : SaddleBlocks) (p : Fin 2 → ℝ) :
    ∃ B, ∀ t ≥ 0, ‖linearTail b t p‖ ≤ B := by
  have bound (v t : ℝ) (hv : 0 ≤ v) (ht : 0 ≤ t) : |Real.exp (-v*t)| ≤ 1 := by
    rw [abs_of_pos (Real.exp_pos _),Real.exp_le_one_iff]
    exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hv) ht
  have hf t (ht : 0 ≤ t) : |forcing b t| ≤ |fuelGasGain b| := by
    rw [forcing,abs_mul,abs_neg]
    exact mul_le_of_le_one_right (abs_nonneg _) (bound _ _ b.rp_pos.le ht)
  let C := |fuelGasGain b|/|-b.gp|
  have hC : 0 ≤ C := div_nonneg (abs_nonneg _) (abs_nonneg _)
  refine ⟨(1+C+|stableGasSlope b|)*‖p‖,?_⟩
  intro t ht
  have dt : |transfer b t| ≤ C := by
    simpa [C,transfer] using perronScalar_bound (p := (0:ℝ)) (neg_ne_zero.mpr b.gp_pos.ne') (forcing_cont b) hf ht
  have dr : |Real.exp (-b.rp*t)*p 1| ≤ ‖p‖ := by
    rw [abs_mul]
    simpa only [one_mul] using mul_le_mul (bound _ _ b.rp_pos.le ht) (norm_le_pi_norm p 1) (abs_nonneg _) zero_le_one
  have dg : |Real.exp (-b.gp*t)*p 0| ≤ ‖p‖ := by
    rw [abs_mul]
    simpa only [one_mul] using mul_le_mul (bound _ _ b.gp_pos.le ht) (norm_le_pi_norm p 0) (abs_nonneg _) zero_le_one
  have dn : 0 ≤ (1+C+|stableGasSlope b|)*‖p‖ := by positivity
  apply (pi_norm_le_iff_of_nonneg dn).mpr
  intro i
  fin_cases i
  · change |Real.exp _*p 0+transfer b t*p 1| ≤ _
    have h := (abs_add_le _ _).trans (add_le_add dg
      (show |transfer b t*p 1| ≤ C*‖p‖ by rw [abs_mul]; exact mul_le_mul dt (norm_le_pi_norm p 1) (abs_nonneg _) hC))
    linarith only [h,mul_nonneg (abs_nonneg (stableGasSlope b)) (norm_nonneg p)]
  · change |stableGasSlope b*Real.exp _*p 1| ≤ _
    rw [mul_assoc,abs_mul]
    linarith only [mul_le_mul_of_nonneg_left dr (abs_nonneg (stableGasSlope b)),mul_nonneg hC (norm_nonneg p),norm_nonneg p]
  · change |Real.exp _*p 1| ≤ _
    linarith only [dr,mul_nonneg hC (norm_nonneg p),mul_nonneg (abs_nonneg (stableGasSlope b)) (norm_nonneg p)]
  · exact (show ‖(0:ℝ)‖ ≤ _ by simpa using dn)

end HopfSpec
