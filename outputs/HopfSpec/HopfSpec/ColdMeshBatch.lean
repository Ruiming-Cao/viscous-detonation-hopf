import HopfSpec.ColdMeshEstimates

noncomputable section
open Set Metric
namespace HopfSpec

/-- Time in the backwards coordinate, measured from the original section. -/
def coldMeshTime (i : ℕ) : ℝ := ((i:ℝ)+1)/100

/-- Each label retains its own predictor, including the predictor on the 9k step. -/
def coldMeshNode (c : CutoffPoint) : ℕ → TailCoord
  | 0 => reversePolynomial (reverseColdInput c) 6 reverseColdTime
  | i+1 => reversePolynomial (coldMeshNode c i) 6 reverseColdTime

def coldMeshRadius (i : ℕ) : ℚ :=
  (12/10^16)*(4/3)^i + (1/(25*10^11))*((4/3)^i-1)

private def budget (i : ℕ) : StepBudget where
  width := 1/100
  lip := 25
  speed := 8/10^6
  tube := 1/10^7
  entry := coldMeshRadius i
  defect := 1/10^11
  exitRadius := coldMeshRadius (i+1)
  gain := ⟨(1,4/3),by norm_num⟩
  scale := 1
  terms := 4

theorem cold_mesh_radius_bound {i : ℕ} (hi : i ≤ 9) :
    (coldMeshRadius i : ℝ) ≤ 6/10^12 := by
  have h : coldMeshRadius i ≤ (6/10^12 : ℚ) := by interval_cases i <;> decide +kernel
  calc
    _ ≤ ((6/10^12:ℚ):ℝ) := Rat.cast_le.mpr h
    _ = _ := by norm_num

private theorem move_le : reverseTaylorMove reverseColdTime 6 ≤ 1/3 := by
  norm_num [reverseTaylorMove,reverseColdTime,Nat.factorial]

private theorem predictor_size (b : TailCoord) {s : ℝ} (hs : s ∈ Icc 0 reverseColdTime) :
    ‖reversePolynomial b 6 s‖ ≤ (4/3)*‖b‖ := by
  have move := (reverse_polynomial_move b 6 hs).trans
    (mul_le_mul_of_nonneg_right move_le (norm_nonneg b))
  have tri := norm_add_le (reversePolynomial b 6 s-b) b
  rw [sub_add_cancel] at tri
  linarith only [move,tri]

private theorem node_size {c : CutoffPoint} (hc : c ∈ reverseColdBox) (i : ℕ) :
    ‖coldMeshNode c i‖ ≤ (4/3:ℝ)^(i+1)*(1/10^8) := by
  have h : reverseColdTime ∈ Icc 0 reverseColdTime := ⟨by norm_num [reverseColdTime],le_rfl⟩
  induction i with
  | zero =>
    simpa [coldMeshNode] using (predictor_size (reverseColdInput c) h).trans
      (mul_le_mul_of_nonneg_left (reverse_input_small hc) (by norm_num : (0:ℝ) ≤ 4/3))
  | succ i ih =>
    calc
      _ ≤ _ := predictor_size (coldMeshNode c i) h
      _ ≤ _ := mul_le_mul_of_nonneg_left ih (by norm_num : (0:ℝ) ≤ 4/3)
      _ = _ := by rw [pow_succ (4/3:ℝ) (i+1)]; ring

private theorem node_small {c : CutoffPoint} (hc : c ∈ reverseColdBox) {i : ℕ} (hi : i < 9) :
    ‖coldMeshNode c i‖ ≤ 14/10^8 := (node_size hc i).trans (by interval_cases i <;> norm_num)

private theorem grid_width (i : ℕ) : coldMeshTime (i+1)-coldMeshTime i=reverseColdTime := by
  simp [coldMeshTime,reverseColdTime]; ring

private theorem grid_data {c : CutoffPoint} (hc : c ∈ reverseColdBox) (i : ℕ) (hi : i < 9) :
    StepData (fun _ x => -coldField x) (coldMeshPath (coldMeshNode c i) (coldMeshTime i))
      (coldMeshSlope (coldMeshNode c i) (coldMeshTime i)) (coldMeshTime i) (coldMeshTime (i+1)) (budget i) := by
  apply cold_mesh_step_data (B := 14/10^8) (R := 3/10^7)
  · linarith only [grid_width i,show 0 ≤ reverseColdTime by norm_num [reverseColdTime]]
  · rw [grid_width]; norm_num [reverseColdTime,budget]
  · exact node_small hc hi
  · norm_num [budget]
  · norm_num
  · rfl
  · norm_num [budget]
  · rw [show ((budget i).width:ℝ)=reverseColdTime by norm_num [budget,reverseColdTime]]
    have := mul_le_mul_of_nonneg_right move_le (by norm_num : (0:ℝ) ≤ 14/10^8)
    exact this.trans (by norm_num [budget])
  · norm_num [budget,Nat.factorial]

/-- A single exact reversed trajectory for all nine new steps, with any initial
state inside the label-specific error ball proved for the previous endpoint. -/
theorem cold_mesh_batch {c : CutoffPoint} (hc : c ∈ reverseColdBox) {x : TailCoord}
    (entry : dist x (coldMeshNode c 0) ≤ 12/10^16) :
    ∃ u, u reverseColdTime=x ∧ solvesOn (fun _ y => -coldField y) u reverseColdTime (1/10) ∧
      ∀ i < 9, ∀ s ∈ Icc (coldMeshTime i) (coldMeshTime (i+1)),
        dist (u s) (coldMeshPath (coldMeshNode c i) (coldMeshTime i) s) ≤ (coldMeshRadius (i+1):ℝ) := by
  obtain ⟨u,start,sol,err⟩ := certifiedMesh_exists (F := fun _ y => -coldField y) coldMeshTime
    (fun i => coldMeshPath (coldMeshNode c i) (coldMeshTime i))
    (fun i => coldMeshSlope (coldMeshNode c i) (coldMeshTime i)) budget (fun _ => 0) (x₀ := x) 9
    (by simpa [coldMeshPath,reverse_polynomial_zero,budget,coldMeshRadius] using entry)
    (fun i hi => ⟨by interval_cases i <;> decide +kernel,grid_data hc i hi⟩)
    (fun i hi => by
      have bound : i < 8 := by omega
      refine ⟨by interval_cases i <;> decide +kernel,?_⟩
      simp [coldMeshPath,grid_width,reverse_polynomial_zero,coldMeshNode])
  exact ⟨u,by simpa [coldMeshTime,reverseColdTime] using start,
    by norm_num [coldMeshTime,reverseColdTime] at sol ⊢; exact sol,err⟩

theorem cold_mesh_predictor_bound {c : CutoffPoint} (hc : c ∈ reverseColdBox) {i : ℕ}
    (hi : i < 9) {s : ℝ} (hs : s ∈ Icc (coldMeshTime i) (coldMeshTime (i+1))) :
    ‖coldMeshPath (coldMeshNode c i) (coldMeshTime i) s‖ ≤ (4/3)*(14/10^8) := by
  apply (predictor_size _ ⟨sub_nonneg.mpr hs.1,(sub_le_sub_right hs.2 _).trans_eq (grid_width i)⟩).trans
  exact mul_le_mul_of_nonneg_left (node_small hc hi) (by norm_num)

theorem cold_mesh_cover {s : ℝ} (hs : s ∈ Icc reverseColdTime (1/10)) :
    ∃ i < 9, s ∈ Icc (coldMeshTime i) (coldMeshTime (i+1)) := by
  have cover (n : ℕ) (h : s ∈ Icc (coldMeshTime 0) (coldMeshTime (n+1))) :
      ∃ i < n+1, s ∈ Icc (coldMeshTime i) (coldMeshTime (i+1)) := by
    induction n with
    | zero => exact ⟨0,by decide,h⟩
    | succ n ih =>
      by_cases mid : s ≤ coldMeshTime (n+1)
      · obtain ⟨i,hi,hit⟩ := ih ⟨h.1,mid⟩
        exact ⟨i,by omega,hit⟩
      · exact ⟨n+1,by omega,le_of_not_ge mid,h.2⟩
  apply cover 8
  norm_num [reverseColdTime,coldMeshTime] at hs ⊢
  exact hs

end HopfSpec
