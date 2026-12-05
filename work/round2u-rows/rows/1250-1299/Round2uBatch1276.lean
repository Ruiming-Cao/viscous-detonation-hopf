import Round2uBatch1276P0
import Round2uBatch1276P1
import Round2uBatch1276P2
import Round2uBatch1276P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1276S0N1536 : Budget r1276Packed 1276 r1276Den 0 1536 307 := @join r1276Packed 1276 r1276Den 0 768 768 48 259 r1276Part0 r1276Part1
private theorem r1276S1536N1172 : Budget r1276Packed 1276 r1276Den 1536 1172 630 := @join r1276Packed 1276 r1276Den 1536 768 404 605 25 r1276Part2 r1276Part3
private theorem r1276S0N2708 : Budget r1276Packed 1276 r1276Den 0 2708 937 := @join r1276Packed 1276 r1276Den 0 1536 1172 307 630 r1276S0N1536 r1276S1536N1172
theorem r1276 : (∑ j : Row, |coeff 1276 j|) ≤ 8/10^11 :=
  close_row 1276 (p:=r1276Packed) (d:=r1276Den) (b:=937) r1276Bits r1276Scale (by decide) r1276S0N2708
#print axioms r1276
end HopfSpec.MixedReport.FrozenRows.RowBatch
