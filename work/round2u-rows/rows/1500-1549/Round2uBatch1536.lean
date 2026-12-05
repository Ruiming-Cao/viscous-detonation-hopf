import Round2uBatch1536P0
import Round2uBatch1536P1
import Round2uBatch1536P2
import Round2uBatch1536P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1536S0N1536 : Budget r1536Packed 1536 r1536Den 0 1536 99 := @join r1536Packed 1536 r1536Den 0 768 768 48 51 r1536Part0 r1536Part1
private theorem r1536S1536N1172 : Budget r1536Packed 1536 r1536Den 1536 1172 625 := @join r1536Packed 1536 r1536Den 1536 768 404 600 25 r1536Part2 r1536Part3
private theorem r1536S0N2708 : Budget r1536Packed 1536 r1536Den 0 2708 724 := @join r1536Packed 1536 r1536Den 0 1536 1172 99 625 r1536S0N1536 r1536S1536N1172
theorem r1536 : (∑ j : Row, |coeff 1536 j|) ≤ 8/10^11 :=
  close_row 1536 (p:=r1536Packed) (d:=r1536Den) (b:=724) r1536Bits r1536Scale (by decide) r1536S0N2708
#print axioms r1536
end HopfSpec.MixedReport.FrozenRows.RowBatch
