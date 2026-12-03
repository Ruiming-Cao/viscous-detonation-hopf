import HopfSpec.ODEMesh

open Set Metric
namespace HopfSpec

private def exampleBudget (i : ℕ) : StepBudget where
  width := 1/4
  lip := 1
  speed := 4
  tube := 2
  entry := if i = 0 then 0 else 1/2
  defect := if i = 0 then 1 else 9/8
  exitRadius := if i = 0 then 3/10 else 1
  gain := ⟨(1,13/10),by norm_num⟩
  scale := 1
  terms := 4

private noncomputable def examplePath (i : ℕ) (_ : ℝ) : ℝ := if i = 0 then 1 else 9/8
private noncomputable def exampleTime (i : ℕ) : ℝ := (i:ℝ)/4

private theorem exampleData (i : ℕ) : StepData (fun _ y : ℝ => y)
    (examplePath i) (fun _ => 0) (exampleTime i) (exampleTime (i+1)) (exampleBudget i) := by
  have hp : |examplePath i (exampleTime i)| ≤ 9/8 := by
    by_cases hi : i = 0 <;> norm_num [examplePath,hi,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 9/8)]
  constructor
  · unfold exampleTime; push_cast; linarith
  · unfold exampleTime; change _ ≤ ((1/4:ℚ):ℝ); push_cast; linarith
  · exact fun _ _ => continuousOn_const
  · exact fun _ _ => by simpa [exampleBudget] using
      (LipschitzWith.id.lipschitzOnWith (s := closedBall (examplePath i (exampleTime i)) (2:ℝ)))
  · intro t ht x hx
    have hdist : |x-examplePath i (exampleTime i)| ≤ 2 := by
      simpa [mem_closedBall,Real.dist_eq,exampleBudget] using hx
    have h := abs_add_le (x-examplePath i (exampleTime i)) (examplePath i (exampleTime i))
    simp only [sub_add_cancel] at h
    change ‖x‖ ≤ ((4:ℚ):ℝ)
    rw [Real.norm_eq_abs]
    push_cast
    linarith
  · intro t _
    exact (hasDerivAt_const _ _).hasDerivWithinAt
  · intro t _
    simp [examplePath,mem_closedBall,exampleBudget]
  · intro t _
    by_cases hi : i = 0 <;> norm_num [exampleBudget,examplePath,hi,Real.dist_eq,
      abs_of_nonneg (by norm_num : (0:ℝ) ≤ 9/8)]

/-- A nonzero residual on both steps and a genuine 1/8 discontinuity in the
approximant. The exact path is differentiable at the joint. -/
theorem twoStep_IVP_example :
    ∃ u : ℝ → ℝ, u 0 = 1 ∧ solvesOn (fun _ y => y) u 0 (1/2) ∧
      (∀ t ∈ Icc (0:ℝ) (1/4), |u t-1| ≤ 3/10) ∧
      ∀ t ∈ Icc (1/4:ℝ) (1/2), |u t-9/8| ≤ 1 := by
  obtain ⟨u,h₀,hu,herr⟩ := certifiedMesh_exists (F := fun _ y : ℝ => y)
    exampleTime examplePath (fun _ _ => 0) exampleBudget (fun _ => 1/8)
    (x₀ := (1:ℝ)) 2 (by norm_num [examplePath,exampleBudget])
    (fun i hi => ⟨by interval_cases i <;> decide +kernel,exampleData i⟩)
    (fun i hi => by
      have : i = 0 := by omega
      subst i
      refine ⟨by decide +kernel, ?_⟩
      norm_num [examplePath,Real.dist_eq,abs_of_nonneg (by norm_num : (0:ℝ) ≤ 1/8)])
  refine ⟨u,by simpa [exampleTime] using h₀,by norm_num [exampleTime] at hu ⊢; exact hu,?_,?_⟩
  · convert herr 0 (by decide) using 1
    norm_num [exampleTime,examplePath,exampleBudget,Real.dist_eq]
  · convert herr 1 (by decide) using 1
    norm_num [exampleTime,examplePath,exampleBudget,Real.dist_eq]

theorem stepCheck_edge_examples :
    let q := exampleBudget 0
    stepCheck {q with lip := 0, exitRadius := 1/4} = true ∧
    stepCheck {q with lip := 0, exitRadius := 1/5} = false ∧
    stepCheck {q with tube := 1/2} = false ∧
    stepCheck {q with exitRadius := 1/5} = false ∧
    jointCheck (3/10) (1/8) (2/5) = false := by decide +kernel

end HopfSpec
