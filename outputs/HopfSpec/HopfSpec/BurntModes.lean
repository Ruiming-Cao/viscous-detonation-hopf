import HopfSpec.ProfileEnds
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

noncomputable section
open Set Filter
open scoped Topology
namespace HopfSpec

private abbrev V := zndVolume 0
private abbrev T := zndTemperature 0
private abbrev ν := diffusivity
private abbrev P := gammaG*freshEnergy
def hotField (a : ℝ) (w : ProfilePoint) : ProfilePoint :=
  ![gasMomentum (w 0) (w 1)/ν,w 0*gasEnergy (w 0) (w 1) (w 2) (w 3)/ν,
    w 0^2*w 3/ν,rate a*Real.exp (-a/(w 1-ignitionTemp))*w 2-w 0^2*w 3/ν]

theorem hot_near (a : ℝ) : profileField a =ᶠ[𝓝 burntPoint] hotField a := by
  have v : 0 < V := lt_trans (by norm_num) (strongBranch_volume_bounds (z := 0) ⟨le_rfl,zero_le_one⟩).1
  have ht := strongBranch_hot (z := 0) ⟨le_rfl,zero_le_one⟩
  have h₁ : ∀ᶠ w : ProfilePoint in 𝓝 burntPoint, 0 < w 0 :=
    (continuous_apply 0).continuousAt (Ioi_mem_nhds (show 0 < burntPoint 0 from v))
  have h₂ : ∀ᶠ w : ProfilePoint in 𝓝 burntPoint, ignitionTemp < w 1 :=
    (continuous_apply 1).continuousAt (Ioi_mem_nhds (show ignitionTemp < burntPoint 1 from ht))
  filter_upwards [h₁,h₂] with w hw hj
  rw [profileField_eq_components a hw.ne']
  simp only [hotField,ignition,if_pos hj]

/-- Matrix of the derivative in the frozen coordinates. -/
def burntJacobian (a : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![(1-2*V+P)/ν,-gammaG/ν,0,0;
     V*(V-1-P)/ν,-V/ν,-V*heat/ν,-V*heat/ν;
     0,0,0,V^2/ν;
     0,0,rate a*ignition a T,-V^2/ν]

private theorem hot_diff (a : ℝ) : DifferentiableAt ℝ (hotField a) burntPoint := by
  have hne : burntPoint 1-ignitionTemp ≠ 0 := (sub_pos.mpr
    (strongBranch_hot (z := 0) ⟨le_rfl,zero_le_one⟩)).ne'
  apply differentiableAt_pi.mpr
  intro i
  fin_cases i <;> simp [hotField,gasMomentum,gasEnergy] <;> fun_prop (disch := assumption)

theorem burntJacobian_derivative (a : ℝ) (v : ProfilePoint) :
    fderiv ℝ (profileField a) burntPoint v = (burntJacobian a).mulVec v := by
  let W := fun t : ℝ => burntPoint+t • v
  have hW : HasDerivAt W v 0 := by
    simpa [W] using (((hasDerivAt_id (0:ℝ)).smul_const v).const_add burntPoint)
  have hW₀ : W 0 = burntPoint := by simp [W]
  have diff := hot_diff a
  have d := diff.hasFDerivAt.comp_hasDerivAt_of_eq 0 hW hW₀.symm
  rw [(hot_near a).fderiv_eq]
  have dx := hasDerivAt_pi.mp hW
  have h0 i : (W 0) i = burntPoint i := congrFun hW₀ i
  have hp := ((dx 0).mul ((dx 0).sub_const 1)).add
    (((dx 1).sub ((dx 0).const_mul freshEnergy)).const_mul gammaG)
  have he := ((((((dx 0).sub_const 1).pow 2).div_const 2).sub ((dx 1).sub_const freshEnergy)).sub
    (((dx 0).sub_const 1).const_mul P)).sub ((((dx 2).add (dx 3)).sub_const 1).const_mul heat)
  have gj := (((dx 0).pow 2).mul (dx 3)).div_const ν
  have hz : DifferentiableAt ℝ (fun t : ℝ => rate a*Real.exp (-a/(W t 1-ignitionTemp))) 0 := by
    have hne : W 0 1 - ignitionTemp ≠ 0 := by
      rw [hW₀]; exact (sub_pos.mpr (strongBranch_hot (z := 0) ⟨le_rfl,zero_le_one⟩)).ne'
    exact (differentiableAt_const _).mul ((differentiableAt_const _).div
      ((dx 1).differentiableAt.sub_const _) hne).exp
  have dc := hasDerivAt_pi.mp d
  funext i
  fin_cases i
  · have eq := (dc 0).unique (hp.neg.div_const ν)
    refine eq.trans ?_
    simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,burntJacobian,h0,burntPoint]
    ring
  · have eq := (dc 1).unique (((dx 0).mul he).div_const ν)
    refine eq.trans ?_
    have hzero := burntGas_zeros.2
    unfold gasEnergy at hzero
    simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,burntJacobian,h0,burntPoint]
    linear_combination (v 0 / ν)*hzero
  · have eq := (dc 2).unique gj
    refine eq.trans ?_
    simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,burntJacobian,h0,burntPoint]
    ring
  · have eq := (dc 3).unique ((hz.hasDerivAt.mul (dx 2)).sub gj)
    refine eq.trans ?_
    simp [Matrix.mulVec,dotProduct,Fin.sum_univ_succ,burntJacobian,h0,burntPoint,ignition,
      if_pos (strongBranch_hot (z := 0) ⟨le_rfl,zero_le_one⟩)]
    ring

private theorem upper_det (A B C D E H L M N Q : ℂ) :
    (!![A,B,0,0; C,D,E,H; 0,0,L,M; 0,0,N,Q] : Matrix (Fin 4) (Fin 4) ℂ).det =
      (A*D-B*C)*(L*Q-M*N) := by
  rw [Matrix.det_succ_row_zero]
  rw [Fin.sum_univ_four]
  simp only [Matrix.det_fin_three,Matrix.submatrix_apply]
  change (-1:ℂ)^0*A*(D*L*Q-D*M*N-E*0*Q+E*M*0+H*0*N-H*L*0) +
    (-1)^1*B*(C*L*Q-C*M*N-E*0*Q+E*M*0+H*0*N-H*L*0) +
    (-1)^2*0*_ + (-1)^3*0*_ = _
  ring

theorem split_quadratic (s d : ℝ) (hd : d < 0) :
    ∃ lo hi : ℝ, lo < 0 ∧ 0 < hi ∧ lo+hi=s ∧ lo*hi=d := by
  let R := Real.sqrt (s^2-4*d)
  have hs : R^2 = s^2-4*d := Real.sq_sqrt (by nlinarith [sq_nonneg s])
  have hp : |s| < R := (Real.lt_sqrt (abs_nonneg s)).mpr (by rw [sq_abs]; linarith)
  refine ⟨(s-R)/2,(s+R)/2,?_,?_,by ring,?_⟩
  · linarith only [(le_abs_self s).trans_lt hp]
  · linarith only [(neg_le_abs s).trans_lt hp]
  · nlinarith only [hs]

/-- The determinant identity holds at every complex spatial frequency and
counts multiplicities, even if two roots from different blocks coincide. -/
theorem burnt_spatial_roots {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ gNeg gPos rNeg rPos : ℝ, gNeg < 0 ∧ 0 < gPos ∧ rNeg < 0 ∧ 0 < rPos ∧
      ∀ s : ℂ, (s • (1 : Matrix (Fin 4) (Fin 4) ℂ) -
        (burntJacobian a).map (fun x : ℝ => (x:ℂ))).det =
        (s-gNeg)*(s-gPos)*(s-rNeg)*(s-rPos) := by
  let A := (1-2*V+P)/ν
  let B := -gammaG/ν
  let C := V*(V-1-P)/ν
  let D := -V/ν
  let H := -V*heat/ν
  let m := V^2/ν
  let k := rate a*ignition a T
  have hν : 0 < ν := by norm_num [diffusivity]
  obtain ⟨hvl,hvu⟩ := strongBranch_volume_bounds (z := 0) ⟨le_rfl,zero_le_one⟩
  have hv : 0 < V := lt_trans (by norm_num) hvl
  have hA : 0 < A := div_pos (by dsimp only [P,gammaG,freshEnergy]; linarith only [hvu]) hν
  have hB : B < 0 := div_neg_of_neg_of_pos (by norm_num [gammaG]) hν
  have hC : C < 0 := div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hv (by
    dsimp only [P,gammaG,freshEnergy]; linarith only [hvu])) hν
  have hD : D < 0 := div_neg_of_neg_of_pos (neg_neg_of_pos hv) hν
  have hm : 0 < m := div_pos (sq_pos_of_pos hv) hν
  have hk : 0 < k := mul_pos (rate_pos ((by norm_num [leftParam] : (0:ℝ) ≤ leftParam).trans ha.1))
    (lt_of_lt_of_le (by norm_num) (burntIgnition_certified ha).1)
  obtain ⟨gNeg,gPos,hgNeg,hgPos,hgs,hgp⟩ := split_quadratic (A+D) (A*D-B*C)
    (sub_neg.mpr ((mul_neg_of_pos_of_neg hA hD).trans (mul_pos_of_neg_of_neg hB hC)))
  obtain ⟨rNeg,rPos,hrNeg,hrPos,hrs,hrp⟩ := split_quadratic (-m) (-(m*k)) (neg_neg_of_pos (mul_pos hm hk))
  refine ⟨gNeg,gPos,rNeg,rPos,hgNeg,hgPos,hrNeg,hrPos,?_⟩
  intro s
  have mat : s • (1 : Matrix (Fin 4) (Fin 4) ℂ) - (burntJacobian a).map (fun x : ℝ => (x:ℂ)) =
      !![s-A,-(B:ℂ),0,0; -(C:ℂ),s-D,-(H:ℂ),-(H:ℂ);
        0,0,s,-(m:ℂ); 0,0,-(k:ℂ),s+m] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [burntJacobian,Matrix.one_apply,Matrix.map_apply,A,B,C,D,H,m,k]
    ring
  rw [mat,upper_det]
  have gas : (s-A)*(s-D) - (-(B:ℂ))*(-(C:ℂ)) = (s-gNeg)*(s-gPos) := by
    have h₁ : (gNeg:ℂ)+gPos=(A:ℂ)+D := by exact_mod_cast hgs
    have h₂ : (gNeg:ℂ)*gPos=(A:ℂ)*D-(B:ℂ)*C := by exact_mod_cast hgp
    linear_combination s*h₁-h₂
  have chem : s*(s+m)-(-(m:ℂ))*(-(k:ℂ)) = (s-rNeg)*(s-rPos) := by
    have h₁ : (rNeg:ℂ)+rPos=-(m:ℂ) := by exact_mod_cast hrs
    have h₂ : (rNeg:ℂ)*rPos=-((m:ℂ)*k) := by exact_mod_cast hrp
    linear_combination s*h₁-h₂
  rw [gas,chem]
  ring

end HopfSpec
