import Round2iChain

noncomputable section
open Set Metric
open scoped BigOperators NNReal
namespace HopfSpec.PhysicalMatching
open QuadraticReport FrozenMatching
open private expand from Round2hMatching

/-- The frozen linear shooting block, with output as row and input as column. -/
def frozenOperator (i : Fin 256) : StateOperator :=
  ContinuousLinearMap.pi fun k => ∑ j, (TransitionNodes.block (arc i) k j) •
    (ContinuousLinearMap.proj j : ProfilePoint →L[ℝ] ℝ)

def reportMagnitude (i : Fin 256) (k j : Fin 4) : ℚ := max (-(vLo i k j)) (vHi i k j)
def reportAt (i : Fin 256) (x : ProfilePoint) := ∀ k j,
  matrixError (fderiv ℝ endpoint x) i k j ∈ Icc (vLo i k j:ℝ) (vHi i k j:ℝ)

/-- Signed error intervals imply a uniform induced maximum-norm estimate. -/
theorem operator_error_of_report {i : Fin 256} {x : ProfilePoint} (hr : reportAt i x)
    {δ : ℝ≥0} (rows : ∀ k, ((∑ j, reportMagnitude i k j : ℚ):ℝ)≤δ) :
    ‖fderiv ℝ endpoint x - frozenOperator i‖ ≤ δ := by
  let L := fderiv ℝ endpoint x
  apply ContinuousLinearMap.opNorm_le_bound _ δ.coe_nonneg
  intro v
  apply (pi_norm_le_iff_of_nonneg (mul_nonneg δ.coe_nonneg (norm_nonneg v))).mpr
  intro k
  have mag j : |matrixError L i k j|≤(reportMagnitude i k j:ℝ) := by
    obtain ⟨a,b⟩ := hr k j
    simp only [reportMagnitude,Rat.cast_max,Rat.cast_neg]
    apply abs_le.mpr
    constructor
    · linarith only [le_max_left (-(vLo i k j:ℝ)) (vHi i k j:ℝ),a]
    · exact b.trans (le_max_right ..)
  have expr : ((L-frozenOperator i) v) k = ∑ j, matrixError L i k j * v j := by
    change L v k - (frozenOperator i v) k=_
    rw [expand]
    simp only [frozenOperator,ContinuousLinearMap.pi_apply,ContinuousLinearMap.sum_apply,
      ContinuousLinearMap.smul_apply,ContinuousLinearMap.proj_apply,smul_eq_mul,
      matrixError,sub_mul,Finset.sum_sub_distrib]
  change |((L-frozenOperator i) v) k| ≤ _
  rw [expr]
  calc |∑ j, matrixError L i k j * v j| ≤ ∑ j, |matrixError L i k j * v j| :=
          Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, (reportMagnitude i k j:ℝ)*‖v‖ := by
          apply Finset.sum_le_sum
          intro j _
          rw [abs_mul]
          exact mul_le_mul (mag j) (norm_le_pi_norm v j) (abs_nonneg _) ((abs_nonneg _).trans (mag j))
       _ ≤ _ := by
          rw [←Finset.sum_mul]
          exact mul_le_mul_of_nonneg_right (by simpa only [Rat.cast_sum] using rows k) (norm_nonneg v)

/-- A secant bound for two independent initial values throughout the closed entrance box. -/
theorem endpoint_secant_of_report {i : Fin 256} (hr : ∀ x, wholeBox i x → reportAt i x)
    {δ : ℝ≥0} (rows : ∀ k, ((∑ j, reportMagnitude i k j:ℚ):ℝ)≤δ)
    {x y : ProfilePoint} (hx : wholeBox i x) (hy : wholeBox i y) :
    ‖(endpoint x - endpoint y) - frozenOperator i (x-y)‖ ≤ δ*‖x-y‖ := by
  let B := closedBall (TransitionMatching.archivedCenters (src i)) (nodeWeight (src i):ℝ)
  have box (z : ProfilePoint) : z∈B ↔ wholeBox i z := by
    simp only [B,mem_closedBall,dist_eq_norm,wholeBox]
  let g := fun z => endpoint z - frozenOperator i z
  have d z (hz : z∈B) : HasFDerivWithinAt g (fderiv ℝ endpoint z-frozenOperator i) B z :=
    ((endpoint_regular i ((box z).mp hz)).hasFDerivAt.sub (frozenOperator i).hasFDerivAt).hasFDerivWithinAt
  have l := (convex_closedBall (TransitionMatching.archivedCenters (src i)) (nodeWeight (src i):ℝ)).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    d (fun z hz=>NNReal.coe_le_coe.mp (operator_error_of_report (hr z ((box z).mp hz)) rows))
  have sec := l.dist_le_mul x ((box x).mpr hx) y ((box y).mpr hy)
  simp only [g,dist_eq_norm] at sec
  rw [map_sub]
  convert sec using 2
  abel

private theorem last_rows (k : Fin 4) : (∑ j, reportMagnitude 255 k j) ≤ (1/10^6:ℚ) := by
  revert k
  decide +kernel

/-- A directly usable bound for the frozen last-section linearization. -/
theorem last_secant_of_report (hr : ∀ z, wholeBox 255 z → reportAt 255 z)
    {x y : ProfilePoint} (hx : wholeBox 255 x) (hy : wholeBox 255 y) :
    ‖(endpoint x-endpoint y)-frozenOperator 255 (x-y)‖ ≤ (1/10^6:ℝ)*‖x-y‖ := by
  have h k : ((∑ j, reportMagnitude 255 k j:ℚ):ℝ) ≤ ((1/10^6:ℝ≥0):ℝ) := by
    simpa only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_pow,NNReal.coe_ofNat,
      Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (last_rows k)
  simpa only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_pow,NNReal.coe_ofNat] using
    endpoint_secant_of_report hr h hx hy

#print axioms operator_error_of_report
#print axioms endpoint_secant_of_report
#print axioms last_secant_of_report
end HopfSpec.PhysicalMatching
