import Round2mMatching

noncomputable section
namespace HopfSpec.MixedReport
open PhysicalMatching FrozenMatching Set Metric Filter
open scoped Topology

/-- A strict remaining budget yields an interior zero for the original residual
and invertible Jacobians throughout the open node box. -/
theorem regular_matching_of_remainder {n : ℕ} (hc : ∀ i, activeArc n i → centerAt i)
    (hd : ∀ i, activeArc n i → derivativeAt i)
    (F R : RowArray → RowArray) (A : RowArray →L[ℝ] RowArray)
    (factor : ∀ z ∈ closedBall (0:RowArray) 1, A (F z) = scaledJumps n z + R z)
    (df : ∀ z ∈ ball (0:RowArray) 1, DifferentiableAt ℝ F z)
    {b k : ℝ} (hk : 0 ≤ k) (center : ‖R 0‖ ≤ b) (room : b+k < 4645/10000)
    (rest : ∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x) - scaledTrial n (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) :
    Function.Bijective A ∧
    (∃ z ∈ ball (0:RowArray) 1, F z = 0 ∧
      ∀ y ∈ closedBall (0:RowArray) 1, F y = 0 → y = z) ∧
    ∀ z ∈ ball (0:RowArray) 1, Function.Bijective (fderiv ℝ F z) := by
  let B := closedBall (0:RowArray) 1
  let T (z : RowArray) := z-A (F z)
  let K : NNReal := ⟨k+103422/10^6,by positivity⟩
  have klt : (K:ℝ) < 1 := by
    have := (norm_nonneg _).trans center
    change k+103422/10^6 < 1
    linarith
  have inc {x y : RowArray} (hx : x ∈ B) (hy : y ∈ B) : ‖T y-T x‖ ≤ K*‖y-x‖ := by
    simpa only [T,factor x hx,factor y hy] using step_increment hd hx hy (rest x hx y hy)
  have lip : LipschitzOnWith K T B := LipschitzOnWith.of_dist_le_mul fun x hx y hy => by
    simpa only [dist_eq_norm] using inc hy hx
  have jac (z : RowArray) (hz : z ∈ ball 0 1) :
      Function.Bijective (A.comp (fderiv ℝ F z)) := by
    let J := A.comp (fderiv ℝ F z)
    have d : HasFDerivAt T (ContinuousLinearMap.id ℝ RowArray - J) z :=
      (hasFDerivAt_id z).sub (A.hasFDerivAt.comp z (df z hz).hasFDerivAt)
    have nhd : B ∈ 𝓝 z := mem_of_superset (isOpen_ball.mem_nhds hz) ball_subset_closedBall
    have small : ‖ContinuousLinearMap.id ℝ RowArray - J‖ ≤ (K:ℝ) := by
      rw [← d.fderiv]; exact norm_fderiv_le_of_lipschitzOn ℝ nhd lip
    have inj : Function.Injective J := by
      intro x y h
      have diff : J (x-y) = 0 := by rw [map_sub,h,sub_self]
      have bd := ((ContinuousLinearMap.id ℝ RowArray-J).le_opNorm (x-y)).trans
        (mul_le_mul_of_nonneg_right small (norm_nonneg _))
      rw [ContinuousLinearMap.sub_apply,ContinuousLinearMap.id_apply,diff,sub_zero] at bd
      by_cases eqn : x=y
      · exact eqn
      · exact False.elim ((not_lt_of_ge bd)
          (mul_lt_of_lt_one_left (norm_pos_iff.mpr (sub_ne_zero.mpr eqn)) klt))
    exact ⟨inj,LinearMap.surjective_of_injective (f:=J.toLinearMap) inj⟩
  have onto : Function.Surjective A := by
    intro y
    obtain ⟨v,h⟩ := (jac 0 (mem_ball_self zero_lt_one)).2 y
    exact ⟨fderiv ℝ F 0 v,h⟩
  have ainj := (LinearMap.injective_iff_surjective (f:=A.toLinearMap)).mpr onto
  obtain ⟨z,⟨hz,zero⟩,unique⟩ := matching_zero_of_remainder hc hd R hk center room.le rest
  have fzero : F z=0 := ainj (by change A (F z) = A 0; rw [map_zero,factor z hz,zero])
  have fixed : T z=z := by simp [T,fzero]
  have interior : z ∈ ball (0:RowArray) 1 := by
    have bd := inc (mem_closedBall_self zero_le_one) hz
    rw [fixed,sub_zero] at bd
    have offset : ‖T 0‖ ≤ 432078/10^6+b := by
      simpa only [T,zero_sub,norm_neg,factor 0 (mem_closedBall_self zero_le_one)] using
        (norm_add_le (scaledJumps n 0) (R 0)).trans (add_le_add (scaled_center hc) center)
    have tri := norm_add_le (z-T 0) (T 0)
    rw [sub_add_cancel] at tri
    have h₁ : ‖z‖ ≤ 1 := by simpa only [mem_closedBall,dist_zero_right] using hz
    have h₂ := mul_le_mul_of_nonneg_left h₁ K.coe_nonneg
    change dist z 0 < 1
    rw [dist_zero_right]
    have bd' := bd.trans (h₂.trans_eq (mul_one _))
    change ‖z-T 0‖ ≤ k+103422/10^6 at bd'
    linarith only [tri,bd',offset,room]
  refine ⟨⟨ainj,onto⟩,⟨z,interior,fzero,fun y hy h => unique y ⟨hy,?_⟩⟩,?_⟩
  · rw [←factor y hy,h,map_zero]
  · intro x hx
    have inj : Function.Injective (fderiv ℝ F x) := fun _ _ he => (jac x hx).1 (congrArg A he)
    exact ⟨inj,LinearMap.surjective_of_injective (f:=(fderiv ℝ F x).toLinearMap) inj⟩

#print axioms regular_matching_of_remainder
end HopfSpec.MixedReport
