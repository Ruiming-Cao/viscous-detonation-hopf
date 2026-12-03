import TransitionNodes
import LeftArcPhysicalDirections

noncomputable section
namespace HopfSpec.TransitionNodes
open LeftArcNodes

private def dirQ : Matrix (Fin 4) (Fin 4) ℚ := fun i j => (directionalNumerator i j : ℚ)/10000
private def rel (n : Fin 325) (j : Fin 4) : ℚ :=
  (dirQ.mulVec (raw n)) j-(427/1000)*(raw n j)

set_option maxRecDepth 30000
set_option maxHeartbeats 20000000

private theorem checked_geometry : ∀ i : Fin 207,
    let n : Fin 325 := ⟨i.val,by omega⟩
    (∀ j, |rel n j| ≤ 1/1000*raw n 2) ∧
    |raw n 0| ≤ (1/4)*raw n 2 ∧ |raw n 1| ≤ (3/5)*raw n 2 ∧ |raw n 3| ≤ (1/3)*raw n 2 := by
  decide +kernel

theorem directional_residual (n : Fin 325) (hn : n.val < 207) :
    ‖directionalMatrix.mulVec (center n) - (427/1000:ℝ) • center n‖ ≤ 1/1000*‖center n‖ := by
  rw [center_norm]
  have nonneg : 0 ≤ (raw n 2 : ℝ) := (center_norm n) ▸ norm_nonneg (center n)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro j
  have q := (Rat.cast_le (K:=ℝ)).mpr ((checked_geometry ⟨n.val,hn⟩).1 j)
  simpa [rel,Matrix.mulVec,dotProduct,Fin.sum_univ_four,dirQ,directionalMatrix,center,
    smul_eq_mul] using q

theorem center_components (n : Fin 325) (hn : n.val < 207) :
    |center n 0| ≤ (1/4)*‖center n‖ ∧ |center n 1| ≤ (3/5)*‖center n‖ ∧
    |center n 3| ≤ (1/3)*‖center n‖ := by
  rw [center_norm]
  obtain ⟨_,a,b,c⟩ := checked_geometry ⟨n.val,hn⟩
  have A := (Rat.cast_le (K:=ℝ)).mpr a
  have B := (Rat.cast_le (K:=ℝ)).mpr b
  have C := (Rat.cast_le (K:=ℝ)).mpr c
  simpa [center] using And.intro A (And.intro B C)

theorem physical_residual (n : Fin 325) (hn : n.val < 207) :
    ‖baseMatrix (center n) - (427/1000:ℝ) • center n‖ ≤ (1/500)*‖center n‖ := by
  have h := norm_sub_le_norm_sub_add_norm_sub (baseMatrix (center n))
    (directionalMatrix.mulVec (center n)) ((427/1000:ℝ) • center n)
  linarith only [h,physical_directional_defect LeftArc.calibrated_rate_mem (center n),
    directional_residual n hn]

/-- The threshold of the uniform rounded-matrix certificate is attained at an actual node. -/
theorem next_direction_fails :
    ∃ j : Fin 4, (1/1000)*raw 207 2 < |rel 207 j| := by decide +kernel

private theorem radius_bound {N : ℕ} (hN : N≤325) {R : ℚ}
    (check : ∀ i : Fin N, raw ⟨i.val,by omega⟩ 2 + radius ⟨i.val,by omega⟩ ≤ R)
    (n : Fin 325) (hn : n.val < N) :
    ‖center n‖+(radius n : ℝ) ≤ (R:ℝ) := by
  rw [center_norm]
  simpa only [Rat.cast_add] using (Rat.cast_le (K:=ℝ)).mpr (check ⟨n.val,hn⟩)

theorem size32 (n : Fin 325) (h : n.val<32) : ‖center n‖+(radius n:ℝ) ≤ 52/10^13 := by
  exact (radius_bound (N:=32) (R:=52/10^13) (by decide) (by decide +kernel) n h).trans_eq (by norm_num)

theorem size48 (n : Fin 325) (h : n.val<48) : ‖center n‖+(radius n:ℝ) ≤ 29/10^12 := by
  exact (radius_bound (N:=48) (R:=29/10^12) (by decide) (by decide +kernel) n h).trans_eq (by norm_num)

theorem size102 (n : Fin 325) (h : n.val<102) : ‖center n‖+(radius n:ℝ) ≤ 1/10^8 := by
  exact (radius_bound (N:=102) (R:=1/10^8) (by decide) (by decide +kernel) n h).trans_eq (by norm_num)

theorem size124 (n : Fin 325) (h : n.val<124) : ‖center n‖+(radius n:ℝ) ≤ 1/10^7 := by
  exact (radius_bound (N:=124) (R:=1/10^7) (by decide) (by decide +kernel) n h).trans_eq (by norm_num)

theorem size146 (n : Fin 325) (h : n.val<146) : ‖center n‖+(radius n:ℝ) ≤ 1/10^6 := by
  exact (radius_bound (N:=146) (R:=1/10^6) (by decide) (by decide +kernel) n h).trans_eq (by norm_num)

theorem size155 (n : Fin 325) (h : n.val<155) : ‖center n‖+(radius n:ℝ) ≤ 1/380000 := by
  exact (radius_bound (N:=155) (R:=1/380000) (by decide) (by decide +kernel) n h).trans_eq (by norm_num)

#print axioms physical_residual
#print axioms center_components
#print axioms size146
end HopfSpec.TransitionNodes
