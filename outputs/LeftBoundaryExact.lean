import LeftLabelBudget

noncomputable section
namespace HopfSpec.LeftFrame

def stableRows (b : SaddleBlocks) : ProfilePoint →L[ℝ] CutoffPoint :=
  (ContinuousLinearMap.pi ![ContinuousLinearMap.proj 1, ContinuousLinearMap.proj 3]).comp
    (b.chart burntScale_pos.ne').symm.toContinuousLinearMap

def stableLift (b : SaddleBlocks) : CutoffPoint →L[ℝ] ProfilePoint :=
  (b.chart burntScale_pos.ne').toContinuousLinearMap.comp
    (ContinuousLinearMap.pi ![0,ContinuousLinearMap.proj 0,0,ContinuousLinearMap.proj 1])

private theorem lift_rows (b : SaddleBlocks) (v : CutoffPoint) :
    free b (stableLift b v)=0 ∧ stableRows b (stableLift b v)=v := by
  have coords : (b.chart burntScale_pos.ne').symm (stableLift b v)=![0,v 0,0,v 1] := by
    change (b.chart burntScale_pos.ne').symm ((b.chart burntScale_pos.ne') _) = _
    rw [ContinuousLinearEquiv.symm_apply_apply]
    funext i; fin_cases i <;> rfl
  constructor <;> funext i <;> fin_cases i
  · exact congrFun coords 0
  · exact congrFun coords 2
  · exact congrFun coords 1
  · exact congrFun coords 3

def leftBoundary (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) (x : ProfilePoint) :=
  stableRows b (x-trace b X (free b x))

/-- Two independent boundary equations impose all four coordinates of the left graph. -/
theorem leftBoundary_zero_iff {b X} (fr : Frame b X) {x : ProfilePoint} (hx : free b x∈U) :
    leftBoundary b X x=0 ↔ x=trace b X (free b x) := by
  let d := x-trace b X (free b x)
  have fp : free b d=0 := by simp [d,(fr.2.2 _ hx).2.1]
  constructor
  · intro q
    have dz : (b.chart burntScale_pos.ne').symm d=0 := by
      funext i; fin_cases i
      · exact congrFun fp 0
      · exact congrFun q 0
      · exact congrFun fp 1
      · exact congrFun q 1
    have dd := congrArg (b.chart burntScale_pos.ne') dz
    exact sub_eq_zero.mp (by simpa only [ContinuousLinearEquiv.apply_symm_apply,map_zero] using dd)
  · intro eqn
    unfold leftBoundary
    rw [sub_eq_zero.mpr eqn,map_zero]

def leftBoundaryJac (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) (x : ProfilePoint) :=
  (stableRows b).comp (ContinuousLinearMap.id ℝ ProfilePoint -
    (fderiv ℝ (trace b X) (free b x)).comp (free b))

theorem leftBoundary_derivative {b X} (fr : Frame b X) {x : ProfilePoint} (hx : free b x∈U) :
    HasFDerivAt (leftBoundary b X) (leftBoundaryJac b X x) x := by
  exact (stableRows b).hasFDerivAt.comp x ((hasFDerivAt_id x).sub
    ((fr.2.2 _ hx).1.comp x (free b).hasFDerivAt))

/-- A fixed, explicit right inverse even for the state-dependent derivative. -/
theorem leftBoundary_right_inverse (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
    (x : ProfilePoint) :
    (leftBoundaryJac b X x).comp (stableLift b)=ContinuousLinearMap.id ℝ CutoffPoint := by
  ext v : 1
  change stableRows b (stableLift b v - fderiv ℝ (trace b X) _ (free b (stableLift b v)))=v
  simp only [(lift_rows b v).1,map_zero,sub_zero,(lift_rows b v).2]

#print axioms leftBoundary_zero_iff
#print axioms leftBoundary_derivative
#print axioms leftBoundary_right_inverse
end HopfSpec.LeftFrame
