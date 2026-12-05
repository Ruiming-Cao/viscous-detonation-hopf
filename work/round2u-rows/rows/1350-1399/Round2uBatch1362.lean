import Round2uBatch1362P0
import Round2uBatch1362P1
import Round2uBatch1362P2
import Round2uBatch1362P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1362S0N1536 : Budget r1362Packed 1362 r1362Den 0 1536 682 := @join r1362Packed 1362 r1362Den 0 768 768 48 634 r1362Part0 r1362Part1
private theorem r1362S1536N1172 : Budget r1362Packed 1362 r1362Den 1536 1172 2402 := @join r1362Packed 1362 r1362Den 1536 768 404 2376 26 r1362Part2 r1362Part3
private theorem r1362S0N2708 : Budget r1362Packed 1362 r1362Den 0 2708 3084 := @join r1362Packed 1362 r1362Den 0 1536 1172 682 2402 r1362S0N1536 r1362S1536N1172
theorem r1362 : (∑ j : Row, |coeff 1362 j|) ≤ 8/10^11 :=
  close_row 1362 (p:=r1362Packed) (d:=r1362Den) (b:=3084) r1362Bits r1362Scale (by decide) r1362S0N2708
#print axioms r1362
end HopfSpec.MixedReport.FrozenRows.RowBatch
