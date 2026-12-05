import Round2uBatch1326P0
import Round2uBatch1326P1
import Round2uBatch1326P2
import Round2uBatch1326P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1326S0N1536 : Budget r1326Packed 1326 r1326Den 0 1536 801 := @join r1326Packed 1326 r1326Den 0 768 768 48 753 r1326Part0 r1326Part1
private theorem r1326S1536N1172 : Budget r1326Packed 1326 r1326Den 1536 1172 2368 := @join r1326Packed 1326 r1326Den 1536 768 404 2342 26 r1326Part2 r1326Part3
private theorem r1326S0N2708 : Budget r1326Packed 1326 r1326Den 0 2708 3169 := @join r1326Packed 1326 r1326Den 0 1536 1172 801 2368 r1326S0N1536 r1326S1536N1172
theorem r1326 : (∑ j : Row, |coeff 1326 j|) ≤ 8/10^11 :=
  close_row 1326 (p:=r1326Packed) (d:=r1326Den) (b:=3169) r1326Bits r1326Scale (by decide) r1326S0N2708
#print axioms r1326
end HopfSpec.MixedReport.FrozenRows.RowBatch
