import HopfSpec.FastSection

noncomputable section
open Set Metric
open scoped NNReal Interval Topology
namespace HopfSpec

private theorem weighted_field {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {y : ProfilePoint} (hy : ‖y‖ ≤ 4/10^8) :
    ‖tangentWeight (baseField y)+(6:ℝ) • tangentWeight y‖ ≤ (433/25)*‖tangentWeight y‖ := by
  have rem := (field_quadratic_at hy (by norm_num)).trans
    (mul_le_mul_of_nonneg_left (tangent_weight_bounds y).1 (by norm_num))
  have eqn : tangentWeight (baseField y)+(6:ℝ) • tangentWeight y =
      (tangentWeight (baseMatrix y)+(6:ℝ) • tangentWeight y)+tangentWeight (baseField y-baseMatrix y) := by
    rw [map_sub]; abel
  rw [eqn]
  refine (norm_add_le _ _).trans ((add_le_add (weighted_fast_linear hm y)
    ((tangent_weight_bounds _).2.trans (mul_le_mul_of_nonneg_left rem (by norm_num)))).trans ?_)
  linarith only [norm_nonneg (tangentWeight y)]

theorem four_unit_weighted_growth {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {y : ℝ → ProfilePoint} (ode : solvesOn (fun _ => baseField) y 0 4)
    (tube : ∀ s ∈ Icc (0:ℝ) 4, ‖y s‖ ≤ 4/10^8) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 4) :
    ‖y t‖ ≤ Real.exp ((283/25)*t)*‖tangentWeight (y 0)‖ := by
  let z s := Real.exp (6*s) • tangentWeight (y s)
  let dz s := Real.exp (6*s) • (tangentWeight (baseField (y s))+(6:ℝ) • tangentWeight (y s))
  have hd s (hs : s ∈ Icc (0:ℝ) 4) : HasDerivWithinAt z (dz s) (Icc 0 4) s := by
    have d := tangentWeight.hasFDerivAt.comp_hasDerivWithinAt s (ode s hs)
    convert ((((hasDerivAt_id s).const_mul 6).exp.hasDerivWithinAt).smul d) using 1
    simp only [dz,id_eq,mul_one,smul_add,smul_smul,Function.comp_apply]
  have bd s (hs : s ∈ Icc (0:ℝ) 4) : ‖dz s‖ ≤ (433/25)*‖z s‖+0 := by
    simp only [dz,z,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),add_zero]
    exact (mul_le_mul_of_nonneg_left (weighted_field hm (tube s hs)) (Real.exp_pos _).le).trans_eq (by ring)
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  rw [gronwallBound_ε0,sub_zero] at gr
  simp only [z,mul_zero,Real.exp_zero,one_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] at gr
  refine (tangent_weight_bounds _).1.trans (le_of_mul_le_mul_left (a := Real.exp (6*t)) ?_ (Real.exp_pos _))
  calc _ ≤ _ := gr
       _ = _ := by rw [←mul_assoc,←Real.exp_add,show 6*t+283/25*t=433/25*t by ring,mul_comm]

/-- Scalar comparison with an explicit primitive on the whole interval. -/
private theorem primitive_comparison {u h du dh : ℝ → ℝ}
    (d : ∀ s ∈ Icc (0:ℝ) 4, HasDerivWithinAt u (du s) (Icc 0 4) s)
    (e : ∀ s ∈ Icc (0:ℝ) 4, HasDerivWithinAt h (dh s) (Icc 0 4) s)
    (bd : ∀ s ∈ Icc (0:ℝ) 4, |du s| ≤ dh s) : |u 4-u 0| ≤ h 4-h 0 := by
  have cmp {f df : ℝ → ℝ} (hd : ∀ s ∈ Icc (0:ℝ) 4, HasDerivWithinAt f (df s) (Icc 0 4) s)
      (pos : ∀ s ∈ Icc (0:ℝ) 4, 0 ≤ df s) : f 0 ≤ f 4 := by
    have mono := monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc (0:ℝ) 4)
      (fun s hs => (hd s hs).continuousWithinAt)
      (fun s hs => (hd s (interior_subset hs)).mono interior_subset) (fun s hs => pos s (interior_subset hs))
    exact mono ⟨le_rfl,by norm_num⟩ ⟨by norm_num,le_rfl⟩ (by norm_num)
  have lo := cmp (fun s hs => (e s hs).add (d s hs))
    (fun s hs => by linarith only [(abs_le.mp (bd s hs)).1])
  have hi := cmp (fun s hs => (e s hs).sub (d s hs))
    (fun s hs => sub_nonneg.mpr (abs_le.mp (bd s hs)).2)
  change h 0+u 0 ≤ h 4+u 4 at lo
  change h 0-u 0 ≤ h 4-u 4 at hi
  exact abs_le.mpr ⟨by linarith only [lo],by linarith only [hi]⟩

theorem four_unit_fast_drift {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {y : ℝ → ProfilePoint} (ode : solvesOn (fun _ => baseField) y 0 4)
    (tube : ∀ s ∈ Icc (0:ℝ) 4, ‖y s‖ ≤ 4/10^8) (initial : ‖tangentWeight (y 0)‖ ≤ 4/10^30) :
    |Real.exp (-b.gp*4)*fastPhysical b (y 4)-fastPhysical b (y 0)| ≤ 105/10^36 := by
  let P := fastPhysical b
  let u s := Real.exp (-b.gp*s)*P (y s)
  let du s := Real.exp (-b.gp*s)*P (baseField (y s)-baseMatrix (y s))
  let C : ℝ := 108500*(4/10^30)^2
  let H s := (C/12)*Real.exp (12*s)
  have d s (hs : s ∈ Icc (0:ℝ) 4) : HasDerivWithinAt u (du s) (Icc 0 4) s := by
    have dp := P.hasFDerivAt.comp_hasDerivWithinAt s (ode s hs)
    convert (((hasDerivAt_id s).const_mul (-b.gp)).exp.hasDerivWithinAt.mul dp) using 1
    simp only [du,P,map_sub,fast_physical_linear hm,id_eq,mul_one,Function.comp_apply]; ring
  have e s (_hs : s ∈ Icc (0:ℝ) 4) : HasDerivWithinAt H (C*Real.exp (12*s)) (Icc 0 4) s := by
    convert ((((hasDerivAt_id s).const_mul 12).exp.const_mul (C/12)).hasDerivWithinAt) using 1
    simp only [id_eq,mul_one]; ring
  have der s (hs : s ∈ Icc (0:ℝ) 4) : |du s| ≤ C*Real.exp (12*s) := by
    have size := (four_unit_weighted_growth hm ode tube hs).trans (mul_le_mul_of_nonneg_left initial (Real.exp_pos _).le)
    have quad := field_quadratic_at (r := ‖y s‖) le_rfl ((tube s hs).trans (by norm_num))
    have proj := (fast_physical_bound hm _).trans (mul_le_mul_of_nonneg_left quad (by norm_num))
    have sqr := mul_self_le_mul_self (norm_nonneg _) size
    have ev := Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right
      (show -b.gp+283/25+283/25 ≤ 12 by linarith only [fast_rate_lower hm]) hs.1)
    change |Real.exp (-b.gp*s)*fastPhysical b _| ≤ _
    rw [abs_mul,abs_of_pos (Real.exp_pos _)]
    calc _ ≤ _ := mul_le_mul_of_nonneg_left proj (Real.exp_pos _).le
         _ ≤ Real.exp (-b.gp*s)*(108500*((Real.exp ((283/25)*s)*(4/10^30))*(Real.exp ((283/25)*s)*(4/10^30)))) := by
               apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
               linarith only [sqr]
         _ = C*Real.exp ((-b.gp+283/25+283/25)*s) := by
               rw [add_mul,add_mul,Real.exp_add,Real.exp_add]; dsimp [C]; ring
         _ ≤ _ := mul_le_mul_of_nonneg_left ev (by dsimp [C]; positivity)
  have h := primitive_comparison d e der
  have ex : Real.exp 48 ≤ 720000000000000000000 :=
    (expCheck_sound (I := NonemptyInterval.pure 48) (J := ⟨(0,720000000000000000000),by decide⟩)
      (m := 48) (n := 10) (by decide +kernel) (x := (48:ℝ)) ⟨by norm_num,by norm_num⟩).2
  change |u 4-u 0| ≤ H 4-H 0 at h
  simp only [u,mul_zero,Real.exp_zero,one_mul] at h
  refine h.trans ?_
  change C/12*Real.exp (12*4)-C/12*Real.exp (12*0) ≤ _
  simp only [C,show (12:ℝ)*4=48 by norm_num,mul_zero,Real.exp_zero,mul_one]
  linarith only [ex]

end HopfSpec
