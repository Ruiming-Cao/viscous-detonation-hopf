import Round2uBatch1685P0
import Round2uBatch1685P1
import Round2uBatch1685P2
import Round2uBatch1685P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1685S0N1536 : Budget r1685Packed 1685 r1685Den 0 1536 96 := @join r1685Packed 1685 r1685Den 0 768 768 48 48 r1685Part0 r1685Part1
private theorem r1685S1536N1172 : Budget r1685Packed 1685 r1685Den 1536 1172 1092 := @join r1685Packed 1685 r1685Den 1536 768 404 1067 25 r1685Part2 r1685Part3
private theorem r1685S0N2708 : Budget r1685Packed 1685 r1685Den 0 2708 1188 := @join r1685Packed 1685 r1685Den 0 1536 1172 96 1092 r1685S0N1536 r1685S1536N1172
theorem r1685 : (∑ j : Row, |coeff 1685 j|) ≤ 8/10^11 :=
  close_row 1685 (p:=r1685Packed) (d:=r1685Den) (b:=1188) r1685Bits r1685Scale (by decide) r1685S0N2708
#print axioms r1685
end HopfSpec.MixedReport.FrozenRows.RowBatch
