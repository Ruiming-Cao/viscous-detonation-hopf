import HopfSpec.StrongBranch
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

noncomputable section
open Set
open scoped Interval
namespace HopfSpec.RateVolume

def Z (v : ℝ) := 275/31*v^2-4899/500*v+29869/15500
def Z' (v : ℝ) := 550/31*v-4899/500
def G (v : ℝ) := v*(gammaG*freshEnergy+1-v)/gammaG-ignitionTemp
def R (v : ℝ) := leftParam/G v

theorem fuel_of_volume {z : ℝ} (hz : z∈Icc 0 1) : Z (zndVolume z)=z := by
  obtain ⟨w,_,root⟩ := strongBranch_root hz
  have h := (root _).2 (Or.inl rfl)
  rw [jumpPolynomial_energy] at h
  unfold Z; norm_num [gammaG,freshEnergy,heat] at h
  linarith only [h]

theorem fuel_deriv (v : ℝ) : HasDerivAt Z (Z' v) v := by
  unfold Z Z'
  convert ((((hasDerivAt_pow 2 v).const_mul (275/31)).sub
    ((hasDerivAt_id v).const_mul (4899/500))).add_const (29869/15500)) using 1
  ring

def V (t : ℝ) := 7/50+t/25
def scaledParam (z : ℝ) := 25*zndVolume z-7/2
def Zt (t : ℝ) := Z (V t)
def Zt' (t : ℝ) := Z' (V t)/25
def H (t : ℝ) := G (V t)

theorem scaledParam_volume (z : ℝ) : V (scaledParam z)=zndVolume z := by unfold V scaledParam; ring

theorem scaled_fuel_deriv (t : ℝ) : HasDerivAt Zt (Zt' t) t := by
  have hv : HasDerivAt V (1/25) t := by
    exact (((hasDerivAt_id t).div_const 25).const_add (7/50))
  convert (fuel_deriv (V t)).comp t hv using 1
  simp [Zt',div_eq_mul_inv]

private def hotKernel (z : ℝ) := Real.exp (leftParam/(zndTemperature z-ignitionTemp))/z

private theorem rate_substitution
    {f zf dz gap : ℝ → ℝ} (fc : Continuous f) (dc : Continuous dz)
    (der : ∀ x, HasDerivAt zf (dz x) x)
    (inverse : ∀ z∈Icc (1/2:ℝ) 1, zf (f z)=z)
    (temp : ∀ z∈Icc (1/2:ℝ) 1, gap (f z)=zndTemperature z-ignitionTemp) :
    rate leftParam =
      (∫ x in f (1/2)..f 1, Real.exp (leftParam/gap x)*dz x/zf x)/10 := by
  have half : (1/2:ℝ)≤1 := by norm_num
  have cover (x : ℝ) (hx : x∈uIcc (f (1/2)) (f 1)) : ∃ z∈Icc (1/2:ℝ) 1, f z=x := by
    simpa only [uIcc_of_le half] using intermediate_value_uIcc fc.continuousOn hx
  have kernel_cont {z : ℝ} (hz : z∈Icc (1/2:ℝ) 1) : ContinuousAt hotKernel z := by
    have hot := strongBranch_hot (z:=z) ⟨by linarith only [hz.1],hz.2⟩
    have nonzero : z≠0 := by linarith only [hz.1]
    unfold hotKernel
    have arg : ContinuousAt (fun w => leftParam/(zndTemperature w-ignitionTemp)) z :=
      continuousAt_const.div (continuous_zndTemperature.continuousAt.sub continuousAt_const)
        (sub_pos.mpr hot).ne'
    exact (Real.continuous_exp.continuousAt.comp arg).div continuousAt_id nonzero
  have sub := intervalIntegral.integral_comp_mul_deriv'
    (a:=f (1/2)) (b:=f 1) (g:=hotKernel) (fun x _ => der x) dc.continuousOn (by
      rintro z ⟨x,hx,rfl⟩
      obtain ⟨y,hy,rfl⟩ := cover x hx
      rw [inverse y hy]; exact (kernel_cont hy).continuousWithinAt)
  rw [inverse (1/2) ⟨le_rfl,half⟩,inverse 1 ⟨half,le_rfl⟩] at sub
  unfold rate
  congr 1
  calc
    _ = ∫ z in (1/2:ℝ)..1, hotKernel z := by
      apply intervalIntegral.integral_congr
      intro z hz
      rw [uIcc_of_le half] at hz
      have hot := strongBranch_hot (z:=z) ⟨by linarith only [hz.1],hz.2⟩
      simp [hotKernel,ignition,hot,neg_div,Real.exp_neg,div_eq_mul_inv,mul_comm]
    _ = _ := sub.symm
    _ = _ := by
      apply intervalIntegral.integral_congr
      intro x hx
      obtain ⟨z,hz,rfl⟩ := cover x hx
      simp only [Function.comp_apply,inverse z hz,temp z hz,hotKernel]; ring

theorem rate_volume_integral :
    rate leftParam = (∫ v in zndVolume (1/2)..zndVolume 1, Real.exp (R v)*Z' v/Z v)/10 := by
  exact rate_substitution (f:=zndVolume) (zf:=Z) (gap:=G)
    (by unfold zndVolume; fun_prop) (by unfold Z'; fun_prop) fuel_deriv
    (fun _ hz => fuel_of_volume ⟨by linarith only [hz.1],hz.2⟩) (fun _ _ => rfl)

theorem rate_scaled_integral :
    rate leftParam = (∫ t in scaledParam (1/2)..scaledParam 1, Real.exp (leftParam/H t)*Zt' t/Zt t)/10 := by
  exact rate_substitution (f:=scaledParam) (zf:=Zt) (gap:=H)
    (by unfold scaledParam zndVolume; fun_prop) (by unfold Zt' V Z'; fun_prop) scaled_fuel_deriv
    (fun z hz => by rw [Zt,scaledParam_volume]; exact fuel_of_volume ⟨by linarith only [hz.1],hz.2⟩)
    (fun z _ => by rw [H,scaledParam_volume]; rfl)

#print axioms fuel_of_volume
#print axioms fuel_deriv
#print axioms scaledParam_volume
#print axioms scaled_fuel_deriv
#print axioms rate_volume_integral
#print axioms rate_scaled_integral
end HopfSpec.RateVolume
