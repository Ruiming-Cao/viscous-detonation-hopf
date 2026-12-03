import Round2qFlowBox
import HopfSpec.BenchmarkBounds

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec.ProfilePhysical
open private barrier in VolumeFlow.invariant_box

/-- The temperature component points strictly upward at and below 1/20 for positive volume. -/
theorem energy_inward (a : ℝ) {x : ProfilePoint} (hv : 0<x 0) (he : x 1≤1/20)
    (hz : x 2+x 3≤1) : 0<profileField a x 1 := by
  rw [profileField_eq_components a hv.ne']
  change 0 < x 0 * gasEnergy (x 0) (x 1) (x 2) (x 3) / diffusivity
  apply div_pos (mul_pos hv _) (by norm_num [diffusivity])
  unfold gasEnergy gammaG freshEnergy heat
  nlinarith only [sq_nonneg (x 0-1-623/50000),he,hz]

/-- This estimate includes the right endpoint, even if volume positivity is only known earlier. -/
theorem energy_until (a : ℝ) {W : ℝ → ProfilePoint}
    (ode : ∀ s, HasDerivAt W (profileField a (W s)) s)
    (species : ∀ s, W s 2+W s 3≤1) {u t : ℝ} (ht : u≤t)
    (hi : 1/20≤W u 1) (vol : ∀ s∈Ioo u t, 0<W s 0) : 1/20≤W t 1 := by
  let H:=t-u
  have H0 : 0≤H := sub_nonneg.mpr ht
  let f (s : ℝ) := -(W (u+s) 1)
  let df (s : ℝ) := -(profileField a (W (u+s)) 1)
  have d (s : ℝ) (_ : s∈Icc 0 H) : HasDerivWithinAt f (df s) (Icc 0 H) s := by
    have g := ((hasDerivAt_pi.mp (ode (u+s))) 1).comp s ((hasDerivAt_id s).const_add u)
    simpa only [f,df,Function.comp_def,id_eq,mul_one] using g.neg.hasDerivWithinAt (s:=Icc 0 H)
  have ini : f 0≤ -(1/20:ℝ) := by simpa [f] using neg_le_neg hi
  have b:=barrier H0 d ini (fun s hs h => by
    have hst : u+s∈Ioo u t := by dsimp [H] at hs; constructor <;> linarith only [hs.1,hs.2]
    exact neg_nonpos.mpr (energy_inward a (vol _ hst) (le_of_lt (neg_lt_neg_iff.mp h)) (species _)).le)
    H (right_mem_Icc.mpr H0)
  have eqn : u+H=t := by dsimp [H]; ring
  simpa only [f,eqn,neg_le_neg_iff] using b

end HopfSpec.ProfilePhysical
