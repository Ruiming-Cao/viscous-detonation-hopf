import Round2uBatch1562P0
import Round2uBatch1562P1
import Round2uBatch1562P2
import Round2uBatch1562P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1562S0N1536 : Budget r1562Packed 1562 r1562Den 0 1536 96 := @join r1562Packed 1562 r1562Den 0 768 768 48 48 r1562Part0 r1562Part1
private theorem r1562S1536N1172 : Budget r1562Packed 1562 r1562Den 1536 1172 2355 := @join r1562Packed 1562 r1562Den 1536 768 404 2330 25 r1562Part2 r1562Part3
private theorem r1562S0N2708 : Budget r1562Packed 1562 r1562Den 0 2708 2451 := @join r1562Packed 1562 r1562Den 0 1536 1172 96 2355 r1562S0N1536 r1562S1536N1172
theorem r1562 : (∑ j : Row, |coeff 1562 j|) ≤ 8/10^11 :=
  close_row 1562 (p:=r1562Packed) (d:=r1562Den) (b:=2451) r1562Bits r1562Scale (by decide) r1562S0N2708
#print axioms r1562
end HopfSpec.MixedReport.FrozenRows.RowBatch
