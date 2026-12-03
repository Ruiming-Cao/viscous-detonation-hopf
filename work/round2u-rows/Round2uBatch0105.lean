import Round2uBatch0105P0
import Round2uBatch0105P1
import Round2uBatch0105P2
import Round2uBatch0105P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0105S0N1536 : Budget r0105Packed 105 r0105Den 0 1536 2409 := @join r0105Packed 105 r0105Den 0 768 768 1107 1302 r0105Part0 r0105Part1
private theorem r0105S1536N1172 : Budget r0105Packed 105 r0105Den 1536 1172 1404 := @join r0105Packed 105 r0105Den 1536 768 404 1379 25 r0105Part2 r0105Part3
private theorem r0105S0N2708 : Budget r0105Packed 105 r0105Den 0 2708 3813 := @join r0105Packed 105 r0105Den 0 1536 1172 2409 1404 r0105S0N1536 r0105S1536N1172
theorem r0105 : (∑ j : Row, |coeff 105 j|) ≤ 8/10^11 :=
  close_row 105 (p:=r0105Packed) (d:=r0105Den) (b:=3813) r0105Bits r0105Scale (by decide) r0105S0N2708
#print axioms r0105
end HopfSpec.MixedReport.FrozenRows.RowBatch
