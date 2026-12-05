import Round2uBatch1512P0
import Round2uBatch1512P1
import Round2uBatch1512P2
import Round2uBatch1512P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1512S0N1536 : Budget r1512Packed 1512 r1512Den 0 1536 105 := @join r1512Packed 1512 r1512Den 0 768 768 48 57 r1512Part0 r1512Part1
private theorem r1512S1536N1172 : Budget r1512Packed 1512 r1512Den 1536 1172 623 := @join r1512Packed 1512 r1512Den 1536 768 404 598 25 r1512Part2 r1512Part3
private theorem r1512S0N2708 : Budget r1512Packed 1512 r1512Den 0 2708 728 := @join r1512Packed 1512 r1512Den 0 1536 1172 105 623 r1512S0N1536 r1512S1536N1172
theorem r1512 : (∑ j : Row, |coeff 1512 j|) ≤ 8/10^11 :=
  close_row 1512 (p:=r1512Packed) (d:=r1512Den) (b:=728) r1512Bits r1512Scale (by decide) r1512S0N2708
#print axioms r1512
end HopfSpec.MixedReport.FrozenRows.RowBatch
