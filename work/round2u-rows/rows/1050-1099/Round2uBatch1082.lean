import Round2uBatch1082P0
import Round2uBatch1082P1
import Round2uBatch1082P2
import Round2uBatch1082P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1082S0N1536 : Budget r1082Packed 1082 r1082Den 0 1536 1464 := @join r1082Packed 1082 r1082Den 0 768 768 48 1416 r1082Part0 r1082Part1
private theorem r1082S1536N1172 : Budget r1082Packed 1082 r1082Den 1536 1172 2364 := @join r1082Packed 1082 r1082Den 1536 768 404 2339 25 r1082Part2 r1082Part3
private theorem r1082S0N2708 : Budget r1082Packed 1082 r1082Den 0 2708 3828 := @join r1082Packed 1082 r1082Den 0 1536 1172 1464 2364 r1082S0N1536 r1082S1536N1172
theorem r1082 : (∑ j : Row, |coeff 1082 j|) ≤ 8/10^11 :=
  close_row 1082 (p:=r1082Packed) (d:=r1082Den) (b:=3828) r1082Bits r1082Scale (by decide) r1082S0N2708
#print axioms r1082
end HopfSpec.MixedReport.FrozenRows.RowBatch
