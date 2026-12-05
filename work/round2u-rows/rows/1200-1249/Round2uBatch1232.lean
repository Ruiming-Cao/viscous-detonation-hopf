import Round2uBatch1232P0
import Round2uBatch1232P1
import Round2uBatch1232P2
import Round2uBatch1232P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1232S0N1536 : Budget r1232Packed 1232 r1232Den 0 1536 340 := @join r1232Packed 1232 r1232Den 0 768 768 48 292 r1232Part0 r1232Part1
private theorem r1232S1536N1172 : Budget r1232Packed 1232 r1232Den 1536 1172 609 := @join r1232Packed 1232 r1232Den 1536 768 404 584 25 r1232Part2 r1232Part3
private theorem r1232S0N2708 : Budget r1232Packed 1232 r1232Den 0 2708 949 := @join r1232Packed 1232 r1232Den 0 1536 1172 340 609 r1232S0N1536 r1232S1536N1172
theorem r1232 : (∑ j : Row, |coeff 1232 j|) ≤ 8/10^11 :=
  close_row 1232 (p:=r1232Packed) (d:=r1232Den) (b:=949) r1232Bits r1232Scale (by decide) r1232S0N2708
#print axioms r1232
end HopfSpec.MixedReport.FrozenRows.RowBatch
