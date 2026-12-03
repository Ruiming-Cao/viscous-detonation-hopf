import Round2uBatch0159P0
import Round2uBatch0159P1
import Round2uBatch0159P2
import Round2uBatch0159P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0159S0N1536 : Budget r0159Packed 159 r0159Den 0 1536 1386 := @join r0159Packed 159 r0159Den 0 768 768 630 756 r0159Part0 r0159Part1
private theorem r0159S1536N1172 : Budget r0159Packed 159 r0159Den 1536 1172 828 := @join r0159Packed 159 r0159Den 1536 768 404 803 25 r0159Part2 r0159Part3
private theorem r0159S0N2708 : Budget r0159Packed 159 r0159Den 0 2708 2214 := @join r0159Packed 159 r0159Den 0 1536 1172 1386 828 r0159S0N1536 r0159S1536N1172
theorem r0159 : (∑ j : Row, |coeff 159 j|) ≤ 8/10^11 :=
  close_row 159 (p:=r0159Packed) (d:=r0159Den) (b:=2214) r0159Bits r0159Scale (by decide) r0159S0N2708
#print axioms r0159
end HopfSpec.MixedReport.FrozenRows.RowBatch
