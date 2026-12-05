import Round2uBatch1501P0
import Round2uBatch1501P1
import Round2uBatch1501P2
import Round2uBatch1501P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1501S0N1536 : Budget r1501Packed 1501 r1501Den 0 1536 166 := @join r1501Packed 1501 r1501Den 0 768 768 48 118 r1501Part0 r1501Part1
private theorem r1501S1536N1172 : Budget r1501Packed 1501 r1501Den 1536 1172 1387 := @join r1501Packed 1501 r1501Den 1536 768 404 1362 25 r1501Part2 r1501Part3
private theorem r1501S0N2708 : Budget r1501Packed 1501 r1501Den 0 2708 1553 := @join r1501Packed 1501 r1501Den 0 1536 1172 166 1387 r1501S0N1536 r1501S1536N1172
theorem r1501 : (∑ j : Row, |coeff 1501 j|) ≤ 8/10^11 :=
  close_row 1501 (p:=r1501Packed) (d:=r1501Den) (b:=1553) r1501Bits r1501Scale (by decide) r1501S0N2708
#print axioms r1501
end HopfSpec.MixedReport.FrozenRows.RowBatch
