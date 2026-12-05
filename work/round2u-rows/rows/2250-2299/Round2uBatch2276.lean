import Round2uBatch2276P0
import Round2uBatch2276P1
import Round2uBatch2276P2
import Round2uBatch2276P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2276S0N1536 : Budget r2276Packed 2276 r2276Den 0 1536 96 := @join r2276Packed 2276 r2276Den 0 768 768 48 48 r2276Part0 r2276Part1
private theorem r2276S1536N1172 : Budget r2276Packed 2276 r2276Den 1536 1172 116 := @join r2276Packed 2276 r2276Den 1536 768 404 68 48 r2276Part2 r2276Part3
private theorem r2276S0N2708 : Budget r2276Packed 2276 r2276Den 0 2708 212 := @join r2276Packed 2276 r2276Den 0 1536 1172 96 116 r2276S0N1536 r2276S1536N1172
theorem r2276 : (∑ j : Row, |coeff 2276 j|) ≤ 8/10^11 :=
  close_row 2276 (p:=r2276Packed) (d:=r2276Den) (b:=212) r2276Bits r2276Scale (by decide) r2276S0N2708
#print axioms r2276
end HopfSpec.MixedReport.FrozenRows.RowBatch
