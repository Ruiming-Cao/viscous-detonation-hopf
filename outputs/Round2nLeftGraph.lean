import LeftBoundaryExact
import Round2mMatching

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

/-- Two boundary rows separate the stable directions left after fixing the two free labels. -/
def SeparatesFreeKernel (b : SaddleBlocks) (L : ProfilePoint →L[ℝ] CutoffPoint) : Prop :=
  ∀ v, free b v = 0 → L v = 0 → v = 0

theorem stableLift_of_free_zero (b : SaddleBlocks) {v : ProfilePoint} (f : free b v=0) :
    stableLift b (stableRows b v)=v := by
  apply (b.chart burntScale_pos.ne').symm.injective
  change (b.chart burntScale_pos.ne').symm ((b.chart burntScale_pos.ne') _) = _
  rw [ContinuousLinearEquiv.symm_apply_apply]
  ext i
  fin_cases i
  · exact (congrFun f 0).symm
  · rfl
  · exact (congrFun f 1).symm
  · rfl

/-- Evaluate the two physical row functionals on the displacement from the true graph. -/
def graphRows (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (L : ProfilePoint →L[ℝ] CutoffPoint) (x : ProfilePoint) : CutoffPoint :=
  L (x - trace b X (free b x))

theorem graphRows_zero {b X} (fr : Frame b X) {L : ProfilePoint →L[ℝ] CutoffPoint}
    (sep : SeparatesFreeKernel b L) {x : ProfilePoint} (hx : free b x ∈ U) :
    graphRows b X L x = 0 ↔ x = trace b X (free b x) := by
  constructor
  · intro zero
    exact sub_eq_zero.mp (sep _ (by rw [map_sub,(fr.2.2 _ hx).2.1,sub_self]) zero)
  · intro h
    unfold graphRows
    rw [sub_eq_zero.mpr h,map_zero]

theorem graphRows_hasFDerivAt {b X} (fr : Frame b X) (L : ProfilePoint →L[ℝ] CutoffPoint)
    {x : ProfilePoint} (hx : free b x ∈ U) :
    HasFDerivAt (graphRows b X L)
      (L.comp (ContinuousLinearMap.id ℝ ProfilePoint -
        (fderiv ℝ (trace b X) (free b x)).comp (free b))) x :=
  L.hasFDerivAt.comp x ((hasFDerivAt_id x).sub ((fr.2.2 _ hx).1.comp x (free b).hasFDerivAt))

/-- Both graph equations together characterize precisely the section values of trapped left tails. -/
theorem graphRows_iff_tail {b X} (fr : Frame b X) {L : ProfilePoint →L[ℝ] CutoffPoint}
    (sep : SeparatesFreeKernel b L) {x : ProfilePoint} (hx : free b x ∈ U) :
    graphRows b X L x = 0 ↔ ∃ w : ℝ → ProfilePoint, w 0 = burntPoint+x ∧
      BurntTrapped leftParam (b.chart burntScale_pos.ne') burntRadius w := by
  rw [graphRows_zero fr sep hx]
  have small : 2*‖free b x‖ ≤ burntRadius := by
    have bound := mem_ball_zero_iff.mp hx
    change ‖free b x‖ < 2/10^23 at bound
    unfold burntRadius
    linarith
  constructor
  · intro onGraph
    obtain ⟨w,hw,coord⟩ := (fr.1.2 _ small).1
    have head : (b.chart burntScale_pos.ne').symm (w 0-burntPoint) = X 0 (free b x) := by
      simpa [burntCoords] using coord 0
    have head' : w 0 - burntPoint = trace b X (free b x) := by
      rw [trace,←head,ContinuousLinearEquiv.apply_symm_apply]
    exact ⟨w,by rw [←onGraph] at head'; rw [←head']; abel,hw⟩
  · rintro ⟨w,head,hw⟩
    have mx : w 0-burntPoint=x := by rw [head]; abel
    have coord := trapped_trace fr hx hw (congrArg (free b) mx) 0 le_rfl
    change x = (b.chart burntScale_pos.ne') (X 0 (free b x))
    rw [←coord]
    simp [burntCoords,mx]

#print axioms stableLift_of_free_zero
#print axioms graphRows_hasFDerivAt
#print axioms graphRows_iff_tail
end HopfSpec.LeftFrame
