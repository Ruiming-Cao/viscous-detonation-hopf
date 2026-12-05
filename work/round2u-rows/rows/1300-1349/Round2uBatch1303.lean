import Round2uBatch1303P0
import Round2uBatch1303P1
import Round2uBatch1303P2
import Round2uBatch1303P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1303S0N1536 : Budget r1303Packed 1303 r1303Den 0 1536 404 := @join r1303Packed 1303 r1303Den 0 768 768 48 356 r1303Part0 r1303Part1
private theorem r1303S1536N1172 : Budget r1303Packed 1303 r1303Den 1536 1172 766 := @join r1303Packed 1303 r1303Den 1536 768 404 741 25 r1303Part2 r1303Part3
private theorem r1303S0N2708 : Budget r1303Packed 1303 r1303Den 0 2708 1170 := @join r1303Packed 1303 r1303Den 0 1536 1172 404 766 r1303S0N1536 r1303S1536N1172
theorem r1303 : (∑ j : Row, |coeff 1303 j|) ≤ 8/10^11 :=
  close_row 1303 (p:=r1303Packed) (d:=r1303Den) (b:=1170) r1303Bits r1303Scale (by decide) r1303S0N2708
#print axioms r1303
end HopfSpec.MixedReport.FrozenRows.RowBatch
