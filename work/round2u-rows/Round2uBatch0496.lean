import Round2uBatch0496P0
import Round2uBatch0496P1
import Round2uBatch0496P2
import Round2uBatch0496P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0496S0N1536 : Budget r0496Packed 496 r0496Den 0 1536 813 := @join r0496Packed 496 r0496Den 0 768 768 229 584 r0496Part0 r0496Part1
private theorem r0496S1536N1172 : Budget r0496Packed 496 r0496Den 1536 1172 627 := @join r0496Packed 496 r0496Den 1536 768 404 602 25 r0496Part2 r0496Part3
private theorem r0496S0N2708 : Budget r0496Packed 496 r0496Den 0 2708 1440 := @join r0496Packed 496 r0496Den 0 1536 1172 813 627 r0496S0N1536 r0496S1536N1172
theorem r0496 : (∑ j : Row, |coeff 496 j|) ≤ 8/10^11 :=
  close_row 496 (p:=r0496Packed) (d:=r0496Den) (b:=1440) r0496Bits r0496Scale (by decide) r0496S0N2708
#print axioms r0496
end HopfSpec.MixedReport.FrozenRows.RowBatch
