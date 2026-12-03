import Round2uBatch0685P0
import Round2uBatch0685P1
import Round2uBatch0685P2
import Round2uBatch0685P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0685S0N1536 : Budget r0685Packed 685 r0685Den 0 1536 1500 := @join r0685Packed 685 r0685Den 0 768 768 205 1295 r0685Part0 r0685Part1
private theorem r0685S1536N1172 : Budget r0685Packed 685 r0685Den 1536 1172 1366 := @join r0685Packed 685 r0685Den 1536 768 404 1341 25 r0685Part2 r0685Part3
private theorem r0685S0N2708 : Budget r0685Packed 685 r0685Den 0 2708 2866 := @join r0685Packed 685 r0685Den 0 1536 1172 1500 1366 r0685S0N1536 r0685S1536N1172
theorem r0685 : (∑ j : Row, |coeff 685 j|) ≤ 8/10^11 :=
  close_row 685 (p:=r0685Packed) (d:=r0685Den) (b:=2866) r0685Bits r0685Scale (by decide) r0685S0N2708
#print axioms r0685
end HopfSpec.MixedReport.FrozenRows.RowBatch
