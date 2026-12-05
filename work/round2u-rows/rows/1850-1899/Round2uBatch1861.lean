import Round2uBatch1861P0
import Round2uBatch1861P1
import Round2uBatch1861P2
import Round2uBatch1861P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1861S0N1536 : Budget r1861Packed 1861 r1861Den 0 1536 96 := @join r1861Packed 1861 r1861Den 0 768 768 48 48 r1861Part0 r1861Part1
private theorem r1861S1536N1172 : Budget r1861Packed 1861 r1861Den 1536 1172 731 := @join r1861Packed 1861 r1861Den 1536 768 404 706 25 r1861Part2 r1861Part3
private theorem r1861S0N2708 : Budget r1861Packed 1861 r1861Den 0 2708 827 := @join r1861Packed 1861 r1861Den 0 1536 1172 96 731 r1861S0N1536 r1861S1536N1172
theorem r1861 : (∑ j : Row, |coeff 1861 j|) ≤ 8/10^11 :=
  close_row 1861 (p:=r1861Packed) (d:=r1861Den) (b:=827) r1861Bits r1861Scale (by decide) r1861S0N2708
#print axioms r1861
end HopfSpec.MixedReport.FrozenRows.RowBatch
