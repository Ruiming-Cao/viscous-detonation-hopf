import Round2uBatch1037P0
import Round2uBatch1037P1
import Round2uBatch1037P2
import Round2uBatch1037P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1037S0N1536 : Budget r1037Packed 1037 r1037Den 0 1536 1035 := @join r1037Packed 1037 r1037Den 0 768 768 48 987 r1037Part0 r1037Part1
private theorem r1037S1536N1172 : Budget r1037Packed 1037 r1037Den 1536 1172 1332 := @join r1037Packed 1037 r1037Den 1536 768 404 1307 25 r1037Part2 r1037Part3
private theorem r1037S0N2708 : Budget r1037Packed 1037 r1037Den 0 2708 2367 := @join r1037Packed 1037 r1037Den 0 1536 1172 1035 1332 r1037S0N1536 r1037S1536N1172
theorem r1037 : (∑ j : Row, |coeff 1037 j|) ≤ 8/10^11 :=
  close_row 1037 (p:=r1037Packed) (d:=r1037Den) (b:=2367) r1037Bits r1037Scale (by decide) r1037S0N2708
#print axioms r1037
end HopfSpec.MixedReport.FrozenRows.RowBatch
