import Round2uBatch1634P0
import Round2uBatch1634P1
import Round2uBatch1634P2
import Round2uBatch1634P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1634S0N1536 : Budget r1634Packed 1634 r1634Den 0 1536 96 := @join r1634Packed 1634 r1634Den 0 768 768 48 48 r1634Part0 r1634Part1
private theorem r1634S1536N1172 : Budget r1634Packed 1634 r1634Den 1536 1172 2025 := @join r1634Packed 1634 r1634Den 1536 768 404 1999 26 r1634Part2 r1634Part3
private theorem r1634S0N2708 : Budget r1634Packed 1634 r1634Den 0 2708 2121 := @join r1634Packed 1634 r1634Den 0 1536 1172 96 2025 r1634S0N1536 r1634S1536N1172
theorem r1634 : (∑ j : Row, |coeff 1634 j|) ≤ 8/10^11 :=
  close_row 1634 (p:=r1634Packed) (d:=r1634Den) (b:=2121) r1634Bits r1634Scale (by decide) r1634S0N2708
#print axioms r1634
end HopfSpec.MixedReport.FrozenRows.RowBatch
