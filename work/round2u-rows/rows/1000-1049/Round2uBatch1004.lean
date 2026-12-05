import Round2uBatch1004P0
import Round2uBatch1004P1
import Round2uBatch1004P2
import Round2uBatch1004P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1004S0N1536 : Budget r1004Packed 1004 r1004Den 0 1536 500 := @join r1004Packed 1004 r1004Den 0 768 768 48 452 r1004Part0 r1004Part1
private theorem r1004S1536N1172 : Budget r1004Packed 1004 r1004Den 1536 1172 583 := @join r1004Packed 1004 r1004Den 1536 768 404 558 25 r1004Part2 r1004Part3
private theorem r1004S0N2708 : Budget r1004Packed 1004 r1004Den 0 2708 1083 := @join r1004Packed 1004 r1004Den 0 1536 1172 500 583 r1004S0N1536 r1004S1536N1172
theorem r1004 : (∑ j : Row, |coeff 1004 j|) ≤ 8/10^11 :=
  close_row 1004 (p:=r1004Packed) (d:=r1004Den) (b:=1083) r1004Bits r1004Scale (by decide) r1004S0N2708
#print axioms r1004
end HopfSpec.MixedReport.FrozenRows.RowBatch
