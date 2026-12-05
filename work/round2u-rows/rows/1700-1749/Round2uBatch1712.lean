import Round2uBatch1712P0
import Round2uBatch1712P1
import Round2uBatch1712P2
import Round2uBatch1712P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1712S0N1536 : Budget r1712Packed 1712 r1712Den 0 1536 96 := @join r1712Packed 1712 r1712Den 0 768 768 48 48 r1712Part0 r1712Part1
private theorem r1712S1536N1172 : Budget r1712Packed 1712 r1712Den 1536 1172 499 := @join r1712Packed 1712 r1712Den 1536 768 404 474 25 r1712Part2 r1712Part3
private theorem r1712S0N2708 : Budget r1712Packed 1712 r1712Den 0 2708 595 := @join r1712Packed 1712 r1712Den 0 1536 1172 96 499 r1712S0N1536 r1712S1536N1172
theorem r1712 : (∑ j : Row, |coeff 1712 j|) ≤ 8/10^11 :=
  close_row 1712 (p:=r1712Packed) (d:=r1712Den) (b:=595) r1712Bits r1712Scale (by decide) r1712S0N2708
#print axioms r1712
end HopfSpec.MixedReport.FrozenRows.RowBatch
