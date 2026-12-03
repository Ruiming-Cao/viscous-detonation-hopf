import QuadraticDirectResult
import QuadraticReportCaps

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticReport
open FrozenMatching LeftArc.WeightedBatch QuadraticDirect

/-- The original signed decimal reports suffice for both row tests. Every
    matrix in the reported intervals is allowed, at every entry-box direction. -/
theorem rows_to_zero (jump : Fin 256 → Fin 4 → ℝ)
    (jacError : Fin 256 → Fin 4 → Fin 4 → ℝ)
    (hc : ∀ i k, jump i k ∈ Set.Icc (cLo i k : ℝ) (cHi i k : ℝ))
    (hj : ∀ i k j, jacError i k j ∈ Set.Icc (vLo i k j : ℝ) (vHi i k j : ℝ)) :
    (∀ q : Row,
      |∑ i, ∑ k, (entry q (QuadraticDirect.source i k) : ℝ)*jump i k|/(rowWeight q : ℝ) ≤ 8/10000) ∧
    ∀ v : Fin 256 → ProfilePoint, (∀ i j, |v i j| ≤ (nodeWeight (node i):ℝ)) →
      ∀ q : Row,
        |∑ i, ∑ k, (entry q (QuadraticDirect.source i k) : ℝ)*(∑ j, jacError i k j*v i j)| /
          (rowWeight q : ℝ) ≤ 1/10000 := by
  constructor
  · exact frozen_center jump (fun i k => center_mem_cap i k (hc i k))
  · intro v hv
    exact frozen_derivative _ (fun i k => variation_mem_cap i k (jacError i k) (v i) (hj i k) (hv i))

#print axioms rows_to_zero
end HopfSpec.QuadraticReport
