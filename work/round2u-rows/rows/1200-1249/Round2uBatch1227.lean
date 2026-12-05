import Round2uBatch1227P0
import Round2uBatch1227P1
import Round2uBatch1227P2
import Round2uBatch1227P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1227S0N1536 : Budget r1227Packed 1227 r1227Den 0 1536 425 := @join r1227Packed 1227 r1227Den 0 768 768 48 377 r1227Part0 r1227Part1
private theorem r1227S1536N1172 : Budget r1227Packed 1227 r1227Den 1536 1172 760 := @join r1227Packed 1227 r1227Den 1536 768 404 735 25 r1227Part2 r1227Part3
private theorem r1227S0N2708 : Budget r1227Packed 1227 r1227Den 0 2708 1185 := @join r1227Packed 1227 r1227Den 0 1536 1172 425 760 r1227S0N1536 r1227S1536N1172
theorem r1227 : (∑ j : Row, |coeff 1227 j|) ≤ 8/10^11 :=
  close_row 1227 (p:=r1227Packed) (d:=r1227Den) (b:=1185) r1227Bits r1227Scale (by decide) r1227S0N2708
#print axioms r1227
end HopfSpec.MixedReport.FrozenRows.RowBatch
