import Round2uBatch1047P0
import Round2uBatch1047P1
import Round2uBatch1047P2
import Round2uBatch1047P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1047S0N1536 : Budget r1047Packed 1047 r1047Den 0 1536 570 := @join r1047Packed 1047 r1047Den 0 768 768 48 522 r1047Part0 r1047Part1
private theorem r1047S1536N1172 : Budget r1047Packed 1047 r1047Den 1536 1172 801 := @join r1047Packed 1047 r1047Den 1536 768 404 776 25 r1047Part2 r1047Part3
private theorem r1047S0N2708 : Budget r1047Packed 1047 r1047Den 0 2708 1371 := @join r1047Packed 1047 r1047Den 0 1536 1172 570 801 r1047S0N1536 r1047S1536N1172
theorem r1047 : (∑ j : Row, |coeff 1047 j|) ≤ 8/10^11 :=
  close_row 1047 (p:=r1047Packed) (d:=r1047Den) (b:=1371) r1047Bits r1047Scale (by decide) r1047S0N2708
#print axioms r1047
end HopfSpec.MixedReport.FrozenRows.RowBatch
