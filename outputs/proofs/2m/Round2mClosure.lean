import Round2mBoundaryBudget
import Round2mFresh

noncomputable section
namespace HopfSpec.MixedReport
open FrozenMatching LeftArc.WeightedBatch PhysicalMatching Metric
open scoped BigOperators

/-- Apply the archived inverse candidate and express its output in node radii. -/
def frozenMap : RowArray →L[ℝ] RowArray := ContinuousLinearMap.pi fun q =>
  (rowWeight q : ℝ)⁻¹ • ∑ i : Row, (entry q i : ℝ) •
    (ContinuousLinearMap.proj i : RowArray →L[ℝ] ℝ)

def closureRows (z : RowArray) : RowArray :=
  Pi.single 2706 (QuadraticZeroSection.phaseResidual (nodes z 672)) +
    Pi.single 2707 (coldError (nodes z 676))

theorem frozenMap_closure (z : RowArray) : frozenMap (closureRows z) = scaledBoundary z := by
  ext q
  simp [frozenMap,closureRows,scaledBoundary,boundaryRows,ContinuousLinearMap.sum_apply,
    Pi.single_apply,mul_add,mul_ite,Finset.sum_add_distrib,div_eq_inv_mul]

/-- G holds the two burnt conditions and 676 four-component jumps in their original rows. -/
def assembledResidual (G : RowArray → RowArray) (z : RowArray) := G z + closureRows z

theorem closure_conditions {G : RowArray → RowArray} {z : RowArray}
    (blank : G z 2706 = 0 ∧ G z 2707 = 0) (zero : assembledResidual G z = 0) :
    QuadraticZeroSection.phaseResidual (nodes z 672) = 0 ∧
      nodes z 676 2 + nodes z 676 3 = 1 := by
  have h := congrFun zero 2706
  have j := congrFun zero 2707
  simp only [assembledResidual,closureRows,Pi.add_apply,Pi.zero_apply,blank.1,blank.2,
    Pi.single_apply,ite_true,ite_false,show (2706:Row) ≠ 2707 by decide,
    show (2707:Row) ≠ 2706 by decide,add_zero,zero_add,eq_self] at h j
  exact ⟨h,sub_eq_zero.mp j⟩

theorem differentiableAt_closure (z : RowArray) : DifferentiableAt ℝ closureRows z := by
  apply differentiableAt_pi.mpr
  intro q
  simp only [closureRows,Pi.add_apply,Pi.single_apply]
  split_ifs
  all_goals
    try simp only [QuadraticZeroSection.phaseResidual,coldError,nodes,displacement,Pi.add_apply]
    fun_prop

/-- Bounds on the remaining jump and burnt rows sufficient for regular matching. -/
def PhysicalClosureTest (n : ℕ) : Prop :=
  ∀ (G R : RowArray → RowArray),
    (∀ z, G z 2706 = 0 ∧ G z 2707 = 0) →
    (∀ z ∈ closedBall (0:RowArray) 1, frozenMap (G z) = scaledJumps n z + R z) →
    (∀ z ∈ ball (0:RowArray) 1, DifferentiableAt ℝ G z) →
    ∀ {b k : ℝ}, 0 ≤ k → ‖R 0‖ ≤ b → b+k < 41/100 →
    (∀ x ∈ closedBall (0:RowArray) 1, ∀ y ∈ closedBall (0:RowArray) 1,
      ‖(y-x) - scaledTrial n (y-x) - scaledBoundaryTrial (y-x) - (R y-R x)‖ ≤ k*‖y-x‖) →
    Function.Bijective frozenMap ∧
    (∃ z ∈ ball (0:RowArray) 1, assembledResidual G z = 0 ∧
      QuadraticZeroSection.phaseResidual (nodes z 672) = 0 ∧
      nodes z 676 2 + nodes z 676 3 = 1 ∧
      ∀ y ∈ closedBall (0:RowArray) 1, assembledResidual G y = 0 → y = z) ∧
    ∀ z ∈ ball (0:RowArray) 1, Function.Bijective (fderiv ℝ (assembledResidual G) z)

theorem assembled_matching_test {n : ℕ} (hc : ∀ i, activeArc n i → centerAt i)
    (hd : ∀ i, activeArc n i → derivativeAt i) : PhysicalClosureTest n := by
  intro G R blank factor df b k hk center room rest
  have eqn (z : RowArray) (hz : z ∈ closedBall 0 1) :
      frozenMap (assembledResidual G z) = scaledJumps n z + (scaledBoundary z + R z) := by
    rw [assembledResidual,map_add,factor z hz,frozenMap_closure]
    abel
  obtain ⟨inv,⟨z,hz,zero,unique⟩,jac⟩ :=
    regular_with_boundary hc hd (assembledResidual G) R frozenMap eqn
      (fun z hz => (df z hz).add (differentiableAt_closure z)) hk center room rest
  have ends := closure_conditions (blank z) zero
  exact ⟨inv,⟨z,hz,zero,ends.1,ends.2,unique⟩,jac⟩

#print axioms frozenMap_closure
#print axioms closure_conditions
#print axioms assembled_matching_test
end HopfSpec.MixedReport
