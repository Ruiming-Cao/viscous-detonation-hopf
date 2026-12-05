import Round2uBatch0845P0
import Round2uBatch0845P1
import Round2uBatch0845P2
import Round2uBatch0845P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0845S0N1536 : Budget r0845Packed 845 r0845Den 0 1536 1277 := @join r0845Packed 845 r0845Den 0 768 768 48 1229 r0845Part0 r0845Part1
private theorem r0845S1536N1172 : Budget r0845Packed 845 r0845Den 1536 1172 1393 := @join r0845Packed 845 r0845Den 1536 768 404 1367 26 r0845Part2 r0845Part3
private theorem r0845S0N2708 : Budget r0845Packed 845 r0845Den 0 2708 2670 := @join r0845Packed 845 r0845Den 0 1536 1172 1277 1393 r0845S0N1536 r0845S1536N1172
theorem r0845 : (∑ j : Row, |coeff 845 j|) ≤ 8/10^11 :=
  close_row 845 (p:=r0845Packed) (d:=r0845Den) (b:=2670) r0845Bits r0845Scale (by decide) r0845S0N2708
#print axioms r0845
end HopfSpec.MixedReport.FrozenRows.RowBatch
