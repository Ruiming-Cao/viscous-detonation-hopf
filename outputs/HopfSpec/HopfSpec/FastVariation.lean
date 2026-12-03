import HopfSpec.FastWeight

noncomputable section
open Set Metric
open scoped NNReal Interval Topology
namespace HopfSpec

private theorem normalized_growth {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {u y : ℝ → ProfilePoint} (ode : solvesOn (fun t v => fderiv ℝ baseField (y t) v) u 0 1)
    (tube : ∀ t ∈ unitSegment, ‖y t‖ ≤ 4/10^8) {t : ℝ} (ht : t ∈ unitSegment) :
    Real.exp (-b.gp*t)*‖tangentWeight (u t)‖ ≤ 2*‖tangentWeight (u 0)‖ := by
  let z s := Real.exp (6*s) • tangentWeight (u s)
  let dz s := Real.exp (6*s) • (tangentWeight (fderiv ℝ baseField (y s) (u s))+(6:ℝ) • tangentWeight (u s))
  have hd s (hs : s ∈ unitSegment) : HasDerivWithinAt z (dz s) unitSegment s := by
    have d := tangentWeight.hasFDerivAt.comp_hasDerivWithinAt s (ode s hs)
    convert ((((hasDerivAt_id s).const_mul 6).exp.hasDerivWithinAt).smul d) using 1
    simp only [dz,id_eq,mul_one,smul_add,smul_smul,Function.comp_apply]
  have bd s (hs : s ∈ unitSegment) : ‖dz s‖ ≤ (b.gp+2/3+6)*‖z s‖+0 := by
    simp only [dz,z,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),add_zero]
    exact (mul_le_mul_of_nonneg_left (fast_tube_shift hm (tube s hs) (u s)) (Real.exp_pos _).le).trans_eq (by ring)
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) t ht
  rw [gronwallBound_ε0,sub_zero] at gr
  simp only [z,mul_zero,Real.exp_zero,one_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _)] at gr
  have e : Real.exp ((2/3)*t) ≤ 2 :=
    (Real.exp_le_exp.mpr (by linarith only [ht.2] : (2/3)*t ≤ 2/3)).trans
    (expCheck_sound (I := NonemptyInterval.pure (2/3)) (J := ⟨(0,2),by decide⟩)
      (m := 12) (n := 6) (by decide +kernel) (x := (2/3:ℝ)) ⟨by norm_num,by norm_num⟩).2
  calc _ = Real.exp ((-b.gp-6)*t)*(Real.exp (6*t)*‖tangentWeight (u t)‖) := by
             rw [←mul_assoc,←Real.exp_add]; congr 2; ring
       _ ≤ _ := mul_le_mul_of_nonneg_left gr (Real.exp_pos _).le
       _ = Real.exp ((2/3)*t)*‖tangentWeight (u 0)‖ := by
             rw [mul_left_comm,←Real.exp_add,show (-b.gp-6)*t+(b.gp+2/3+6)*t=(2/3)*t by ring,mul_comm]
       _ ≤ _ := mul_le_mul_of_nonneg_right e (norm_nonneg _)

/-- One unit of the variational flow, divided by the linear fast gain. -/
def fastTangentStep (d : FirstJoinData) (x v : ProfilePoint) : ProfilePoint :=
  Real.exp (-d.modes.gp) • (fderiv ℝ (d.forward 1) x v)

theorem fast_tangent_step (d : FirstJoinData) {x : ProfilePoint} (hx : ‖x‖ ≤ 2/10^13)
    (tube : ∀ t ∈ unitSegment, ‖d.forward t x‖ ≤ 4/10^8) (v : ProfilePoint) :
    ‖tangentWeight (fastTangentStep d x v)‖ ≤ 2*‖tangentWeight v‖ ∧
    |fastPhysical d.modes (fastTangentStep d x v)-fastPhysical d.modes v| ≤
      (11/1000)*‖tangentWeight v‖ := by
  let b := d.modes
  let P := fastPhysical b
  have hm : b.matrix=burntJacobian leftParam := d.graph.1
  have one : (1:ℝ) ∈ unitSegment := ⟨zero_le_one,le_rfl⟩
  obtain ⟨V,V0,D,ode⟩ := d.advance.variation x hx
  let u t := V t v
  have u0 : u 0=v := by simp [u,V0]
  have u1 : fderiv ℝ (d.forward 1) x v=u 1 := by rw [(D 1 one).1.fderiv]
  have growth t (ht : t ∈ unitSegment) :
      Real.exp (-b.gp*t)*‖tangentWeight (u t)‖ ≤ 2*‖tangentWeight v‖ := by
    simpa only [u0] using normalized_growth hm (u := u) (ode v) tube ht
  constructor
  · simpa only [fastTangentStep,u1,map_smul,norm_smul,Real.norm_eq_abs,abs_of_pos (Real.exp_pos _),mul_one,b] using growth 1 one
  let z t := Real.exp (-b.gp*t)*P (u t)-P v
  let R t := fderiv ℝ baseField (d.forward t x)-baseMatrix
  let dz t := Real.exp (-b.gp*t)*P (R t (u t))
  have hd t (ht : t ∈ unitSegment) : HasDerivWithinAt z (dz t) unitSegment t := by
    have dp := P.hasFDerivAt.comp_hasDerivWithinAt t (ode v t ht)
    have dr := (((((hasDerivAt_id t).const_mul (-b.gp)).exp.hasDerivWithinAt).mul dp).sub_const (P v))
    convert dr using 1
    simp only [dz,R,ContinuousLinearMap.sub_apply,P,map_sub,fast_physical_linear hm,id_eq,mul_one,Function.comp_apply,u]
    ring
  have bd t (ht : t ∈ unitSegment) : ‖dz t‖ ≤ 0*‖z t‖+(11/1000)*‖tangentWeight v‖ := by
    have rem := ((R t).le_opNorm (u t)).trans (mul_le_mul (fast_tube_jacobian (tube t ht)) (tangent_weight_bounds _).1
      (norm_nonneg _) (by norm_num))
    have proj := (fast_physical_bound hm (R t (u t))).trans (mul_le_mul_of_nonneg_left rem (by norm_num))
    simp only [Real.norm_eq_abs,dz,abs_mul,abs_of_pos (Real.exp_pos _),zero_mul,zero_add]
    calc _ ≤ _ := mul_le_mul_of_nonneg_left proj (Real.exp_pos _).le
         _ = (35*(155/10^6))*(Real.exp (-b.gp*t)*‖tangentWeight (u t)‖) := by ring
         _ ≤ _ := mul_le_mul_of_nonneg_left (growth t ht) (by norm_num : (0:ℝ) ≤ 35*(155/10^6))
         _ ≤ _ := by linarith only [norm_nonneg (tangentWeight v)]
  have gr := norm_le_gronwallBound_of_norm_deriv_right_le (fun s hs => (hd s hs).continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem hs))
    (le_refl _) (fun s hs => bd s (Ico_subset_Icc_self hs)) 1 one
  have iz : z 0=0 := by simp [z,u0]
  simpa only [gronwallBound_K0,iz,norm_zero,sub_zero,zero_add,mul_one,z,Real.norm_eq_abs,
    fastTangentStep,u1,map_smul,smul_eq_mul,P,b] using gr

end HopfSpec
