import Round2uBatch1963P0
import Round2uBatch1963P1
import Round2uBatch1963P2
import Round2uBatch1963P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1963S0N1536 : Budget r1963Packed 1963 r1963Den 0 1536 96 := @join r1963Packed 1963 r1963Den 0 768 768 48 48 r1963Part0 r1963Part1
private theorem r1963S1536N1172 : Budget r1963Packed 1963 r1963Den 1536 1172 366 := @join r1963Packed 1963 r1963Den 1536 768 404 341 25 r1963Part2 r1963Part3
private theorem r1963S0N2708 : Budget r1963Packed 1963 r1963Den 0 2708 462 := @join r1963Packed 1963 r1963Den 0 1536 1172 96 366 r1963S0N1536 r1963S1536N1172
theorem r1963 : (∑ j : Row, |coeff 1963 j|) ≤ 8/10^11 :=
  close_row 1963 (p:=r1963Packed) (d:=r1963Den) (b:=462) r1963Bits r1963Scale (by decide) r1963S0N2708
#print axioms r1963
end HopfSpec.MixedReport.FrozenRows.RowBatch
