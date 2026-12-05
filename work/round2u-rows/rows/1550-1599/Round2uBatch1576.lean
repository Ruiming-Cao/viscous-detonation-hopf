import Round2uBatch1576P0
import Round2uBatch1576P1
import Round2uBatch1576P2
import Round2uBatch1576P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1576S0N1536 : Budget r1576Packed 1576 r1576Den 0 1536 96 := @join r1576Packed 1576 r1576Den 0 768 768 48 48 r1576Part0 r1576Part1
private theorem r1576S1536N1172 : Budget r1576Packed 1576 r1576Den 1536 1172 554 := @join r1576Packed 1576 r1576Den 1536 768 404 529 25 r1576Part2 r1576Part3
private theorem r1576S0N2708 : Budget r1576Packed 1576 r1576Den 0 2708 650 := @join r1576Packed 1576 r1576Den 0 1536 1172 96 554 r1576S0N1536 r1576S1536N1172
theorem r1576 : (∑ j : Row, |coeff 1576 j|) ≤ 8/10^11 :=
  close_row 1576 (p:=r1576Packed) (d:=r1576Den) (b:=650) r1576Bits r1576Scale (by decide) r1576S0N2708
#print axioms r1576
end HopfSpec.MixedReport.FrozenRows.RowBatch
