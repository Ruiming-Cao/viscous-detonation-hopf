import Round2uBatch0311P0
import Round2uBatch0311P1
import Round2uBatch0311P2
import Round2uBatch0311P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0311S0N1536 : Budget r0311Packed 311 r0311Den 0 1536 1241 := @join r0311Packed 311 r0311Den 0 768 768 502 739 r0311Part0 r0311Part1
private theorem r0311S1536N1172 : Budget r0311Packed 311 r0311Den 1536 1172 824 := @join r0311Packed 311 r0311Den 1536 768 404 799 25 r0311Part2 r0311Part3
private theorem r0311S0N2708 : Budget r0311Packed 311 r0311Den 0 2708 2065 := @join r0311Packed 311 r0311Den 0 1536 1172 1241 824 r0311S0N1536 r0311S1536N1172
theorem r0311 : (∑ j : Row, |coeff 311 j|) ≤ 8/10^11 :=
  close_row 311 (p:=r0311Packed) (d:=r0311Den) (b:=2065) r0311Bits r0311Scale (by decide) r0311S0N2708
#print axioms r0311
end HopfSpec.MixedReport.FrozenRows.RowBatch
