import Round2uBatch1171P0
import Round2uBatch1171P1
import Round2uBatch1171P2
import Round2uBatch1171P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1171S0N1536 : Budget r1171Packed 1171 r1171Den 0 1536 470 := @join r1171Packed 1171 r1171Den 0 768 768 48 422 r1171Part0 r1171Part1
private theorem r1171S1536N1172 : Budget r1171Packed 1171 r1171Den 1536 1172 821 := @join r1171Packed 1171 r1171Den 1536 768 404 796 25 r1171Part2 r1171Part3
private theorem r1171S0N2708 : Budget r1171Packed 1171 r1171Den 0 2708 1291 := @join r1171Packed 1171 r1171Den 0 1536 1172 470 821 r1171S0N1536 r1171S1536N1172
theorem r1171 : (∑ j : Row, |coeff 1171 j|) ≤ 8/10^11 :=
  close_row 1171 (p:=r1171Packed) (d:=r1171Den) (b:=1291) r1171Bits r1171Scale (by decide) r1171S0N2708
#print axioms r1171
end HopfSpec.MixedReport.FrozenRows.RowBatch
