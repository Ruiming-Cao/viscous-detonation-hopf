import Round2uBatch2634P0
import Round2uBatch2634P1
import Round2uBatch2634P2
import Round2uBatch2634P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2634S0N1536 : Budget r2634Packed 2634 r2634Den 0 1536 96 := @join r2634Packed 2634 r2634Den 0 768 768 48 48 r2634Part0 r2634Part1
private theorem r2634S1536N1172 : Budget r2634Packed 2634 r2634Den 1536 1172 3180 := @join r2634Packed 2634 r2634Den 1536 768 404 48 3132 r2634Part2 r2634Part3
private theorem r2634S0N2708 : Budget r2634Packed 2634 r2634Den 0 2708 3276 := @join r2634Packed 2634 r2634Den 0 1536 1172 96 3180 r2634S0N1536 r2634S1536N1172
theorem r2634 : (∑ j : Row, |coeff 2634 j|) ≤ 8/10^11 :=
  close_row 2634 (p:=r2634Packed) (d:=r2634Den) (b:=3276) r2634Bits r2634Scale (by decide) r2634S0N2708
#print axioms r2634
end HopfSpec.MixedReport.FrozenRows.RowBatch
