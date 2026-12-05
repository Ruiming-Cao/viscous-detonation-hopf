import Round2uBatch1846P0
import Round2uBatch1846P1
import Round2uBatch1846P2
import Round2uBatch1846P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1846S0N1536 : Budget r1846Packed 1846 r1846Den 0 1536 96 := @join r1846Packed 1846 r1846Den 0 768 768 48 48 r1846Part0 r1846Part1
private theorem r1846S1536N1172 : Budget r1846Packed 1846 r1846Den 1536 1172 1388 := @join r1846Packed 1846 r1846Den 1536 768 404 1362 26 r1846Part2 r1846Part3
private theorem r1846S0N2708 : Budget r1846Packed 1846 r1846Den 0 2708 1484 := @join r1846Packed 1846 r1846Den 0 1536 1172 96 1388 r1846S0N1536 r1846S1536N1172
theorem r1846 : (∑ j : Row, |coeff 1846 j|) ≤ 8/10^11 :=
  close_row 1846 (p:=r1846Packed) (d:=r1846Den) (b:=1484) r1846Bits r1846Scale (by decide) r1846S0N2708
#print axioms r1846
end HopfSpec.MixedReport.FrozenRows.RowBatch
