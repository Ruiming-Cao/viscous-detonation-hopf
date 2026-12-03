import Round2uRowBridge
import Round2uSum2706
open scoped BigOperators
namespace HopfSpec.MixedReport.FrozenRows.RowKernel
set_option maxHeartbeats 0
set_option maxRecDepth 4000

theorem sum2706_exact : (∑ j : LeftArc.WeightedBatch.Row, |coeff 2706 j|) =
    (2688125280978241033680322078628643012585195950844125368625946657142204342570667873978876767656054395719936510632338563925099354048652779491663738557727130500770356982959786798274114382333950385265230476213280822663:ℚ)/35778797824010001233974624561797506201561970269591234282890389869062617328882088339119230222337258666786391940821809465319689573612627818276483002984238134382356651558549777374800515878066008249822999099080833063874618982400 := by
  rw [sum_eq]
  change ((sumFrom (ab FrozenMatching.packedA[2706]! 2706) 0 2708 : ℤ):ℚ) /
    (IntCheck.denominator 2706 : ℚ) = _
  rw [←raw_row_identity]
  rw [sum0_2708]
  decide +kernel

theorem sum2706_bounds :
    (75131794371646:ℚ)/10^24 < (∑ j : LeftArc.WeightedBatch.Row, |coeff 2706 j|) ∧
    (∑ j : LeftArc.WeightedBatch.Row, |coeff 2706 j|) < (75131794371647:ℚ)/10^24 := by
  rw [sum2706_exact]
  decide +kernel
end HopfSpec.MixedReport.FrozenRows.RowKernel
