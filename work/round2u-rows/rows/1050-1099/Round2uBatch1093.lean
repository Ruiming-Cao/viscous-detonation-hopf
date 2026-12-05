import Round2uBatch1093P0
import Round2uBatch1093P1
import Round2uBatch1093P2
import Round2uBatch1093P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1093S0N1536 : Budget r1093Packed 1093 r1093Den 0 1536 890 := @join r1093Packed 1093 r1093Den 0 768 768 48 842 r1093Part0 r1093Part1
private theorem r1093S1536N1172 : Budget r1093Packed 1093 r1093Den 1536 1172 1408 := @join r1093Packed 1093 r1093Den 1536 768 404 1383 25 r1093Part2 r1093Part3
private theorem r1093S0N2708 : Budget r1093Packed 1093 r1093Den 0 2708 2298 := @join r1093Packed 1093 r1093Den 0 1536 1172 890 1408 r1093S0N1536 r1093S1536N1172
theorem r1093 : (∑ j : Row, |coeff 1093 j|) ≤ 8/10^11 :=
  close_row 1093 (p:=r1093Packed) (d:=r1093Den) (b:=2298) r1093Bits r1093Scale (by decide) r1093S0N2708
#print axioms r1093
end HopfSpec.MixedReport.FrozenRows.RowBatch
