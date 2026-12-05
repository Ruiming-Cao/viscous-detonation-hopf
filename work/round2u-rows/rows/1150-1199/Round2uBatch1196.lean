import Round2uBatch1196P0
import Round2uBatch1196P1
import Round2uBatch1196P2
import Round2uBatch1196P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1196S0N1536 : Budget r1196Packed 1196 r1196Den 0 1536 385 := @join r1196Packed 1196 r1196Den 0 768 768 48 337 r1196Part0 r1196Part1
private theorem r1196S1536N1172 : Budget r1196Packed 1196 r1196Den 1536 1172 641 := @join r1196Packed 1196 r1196Den 1536 768 404 616 25 r1196Part2 r1196Part3
private theorem r1196S0N2708 : Budget r1196Packed 1196 r1196Den 0 2708 1026 := @join r1196Packed 1196 r1196Den 0 1536 1172 385 641 r1196S0N1536 r1196S1536N1172
theorem r1196 : (∑ j : Row, |coeff 1196 j|) ≤ 8/10^11 :=
  close_row 1196 (p:=r1196Packed) (d:=r1196Den) (b:=1026) r1196Bits r1196Scale (by decide) r1196S0N2708
#print axioms r1196
end HopfSpec.MixedReport.FrozenRows.RowBatch
