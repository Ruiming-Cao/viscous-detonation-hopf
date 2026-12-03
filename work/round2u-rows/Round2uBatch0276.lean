import Round2uBatch0276P0
import Round2uBatch0276P1
import Round2uBatch0276P2
import Round2uBatch0276P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0276S0N1536 : Budget r0276Packed 276 r0276Den 0 1536 921 := @join r0276Packed 276 r0276Den 0 768 768 374 547 r0276Part0 r0276Part1
private theorem r0276S1536N1172 : Budget r0276Packed 276 r0276Den 1536 1172 585 := @join r0276Packed 276 r0276Den 1536 768 404 560 25 r0276Part2 r0276Part3
private theorem r0276S0N2708 : Budget r0276Packed 276 r0276Den 0 2708 1506 := @join r0276Packed 276 r0276Den 0 1536 1172 921 585 r0276S0N1536 r0276S1536N1172
theorem r0276 : (∑ j : Row, |coeff 276 j|) ≤ 8/10^11 :=
  close_row 276 (p:=r0276Packed) (d:=r0276Den) (b:=1506) r0276Bits r0276Scale (by decide) r0276S0N2708
#print axioms r0276
end HopfSpec.MixedReport.FrozenRows.RowBatch
