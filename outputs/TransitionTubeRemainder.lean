import TransitionScaledFlow
import LeftArcCalibrated

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec.TransitionQuarter
open LeftArc

private theorem calibrated_lip {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ 1/100) :
    LipschitzOnWith (Real.toNNReal (418*r)) (fun x => baseField x-baseMatrix x) (closedBall 0 r) := by
  have par : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have l := burnt_remainder_lipschitz par hr hs
  have kr := calibrated_rate_mem
  norm_num [encloses,BurntTightInputs.rateBox] at kr
  have val : 0 ≤ rate leftParam := by linarith only [kr.1]
  have coeff : 200+24*|rate leftParam| ≤ 418 := by rw [abs_of_nonneg val]; linarith only [kr.2]
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  change dist (profileField leftParam (burntPoint+x)-fderiv ℝ _ burntPoint x)
    (profileField leftParam (burntPoint+y)-fderiv ℝ _ burntPoint y) ≤ _
  rw [burntJacobian_derivative,burntJacobian_derivative,Real.coe_toNNReal _ (by positivity)]
  have e := l.dist_le_mul x hx y hy
  rw [Real.coe_toNNReal _ (by positivity)] at e
  exact e.trans (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right coeff hr) dist_nonneg)

theorem calibrated_jacobian {S : ℝ} (hS : 0<S) (hs : S≤1/10000)
    {y : ProfilePoint} (hy : ‖y‖≤S) : ‖fderiv ℝ baseField y-baseMatrix‖ ≤ 420*S := by
  let r := (1001/1000:ℝ)*S
  have hr : 0 ≤ r := by dsimp [r]; positivity
  have l := calibrated_lip hr (by dsimp [r]; linarith only [hs])
  have mem := mem_ball_zero_iff.mpr (hy.trans_lt (by dsimp [r]; linarith only [hS] : S<r))
  have v := norm_fderiv_le_of_lipschitzOn ℝ (closedBall_mem_nhds_of_mem mem) l
  have df := (baseField_smooth_near (hy.trans hs)).differentiableAt (by norm_num)
  rw [(df.hasFDerivAt.sub baseMatrix.hasFDerivAt).fderiv,Real.coe_toNNReal _ (by positivity)] at v
  exact v.trans (by dsimp [r]; linarith only [hS])

theorem calibrated_field {S : ℝ} (hS : 0≤S) (hs : S≤1/100)
    {y : ProfilePoint} (hy : ‖y‖≤S) : ‖baseField y-baseMatrix y‖ ≤ 418*S*‖y‖ := by
  have v := (calibrated_lip hS hs).dist_le_mul y (mem_closedBall_zero_iff.mpr hy) 0
    (mem_closedBall_self hS)
  rw [Real.coe_toNNReal _ (mul_nonneg (by norm_num) hS)] at v
  simpa only [baseField_zero,map_zero,sub_zero,dist_zero_right] using v

theorem QuarterFlow.tube_remainder {U : NodeEvolution} (flow : QuarterFlow U)
    {L : ℝ → StateOperator} (l0 : L 0=ContinuousLinearMap.id ℝ ProfilePoint)
    (leq : ∀ h, solvesOn (fun _ => baseMatrix) (fun s => L s h) 0 1)
    {x : ProfilePoint} (hx : ‖x‖≤quarterEntry) {S : ℝ} (hS : 0<S) (hs : S≤1/10000)
    (tube : ∀ t ∈ quarter, ‖U t x‖≤S) {t : ℝ} (ht : t∈quarter) :
    ‖U t x-L t x‖ ≤ 4*418*S^2 ∧
      ‖fderiv ℝ (U t) x-L t‖ ≤ 4*420*71*S := by
  obtain ⟨V,v0,vd,veq⟩ := flow.variation x hx
  constructor
  · have g := compare_linear (u := fun s => U s x) (du := fun s => baseField (U s x))
      (ε := 418*S*S) (by positivity) (flow.trajectory x hx) (leq x)
      (by change U 0 x=L 0 x; rw [flow.initial,l0]; rfl)
      (fun s h => (calibrated_field hS.le (hs.trans (by norm_num)) (tube s h)).trans
        (mul_le_mul_of_nonneg_left (tube s h) (by positivity))) ht
    linarith only [g]
  · rw [(vd t ht).1.fderiv]
    apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
    intro h
    have g := compare_linear (u := fun s => V s h)
      (du := fun s => fderiv ℝ baseField (U s x) (V s h))
      (ε := 420*S*(71*‖h‖)) (by positivity) (veq h) (leq h)
      (by change V 0 h=L 0 h; rw [v0,l0]) (fun s ht' => ?_) ht
    · change ‖V t h-L t h‖ ≤ _
      linarith only [g]
    · exact ((fderiv ℝ baseField (U s x)-baseMatrix).le_opNorm (V s h)).trans
        (mul_le_mul (calibrated_jacobian hS hs (tube s ht')) (((V s).le_opNorm h).trans
          (mul_le_mul_of_nonneg_right (vd s ht').2 (norm_nonneg h))) (norm_nonneg _) (by positivity))

#print axioms calibrated_jacobian
#print axioms calibrated_field
#print axioms QuarterFlow.tube_remainder
end HopfSpec.TransitionQuarter
