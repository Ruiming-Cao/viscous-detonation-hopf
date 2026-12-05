import Round2uBatch0809P0
import Round2uBatch0809P1
import Round2uBatch0809P2
import Round2uBatch0809P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0809S0N1536 : Budget r0809Packed 809 r0809Den 0 1536 1313 := @join r0809Packed 809 r0809Den 0 768 768 48 1265 r0809Part0 r0809Part1
private theorem r0809S1536N1172 : Budget r0809Packed 809 r0809Den 1536 1172 1349 := @join r0809Packed 809 r0809Den 1536 768 404 1324 25 r0809Part2 r0809Part3
private theorem r0809S0N2708 : Budget r0809Packed 809 r0809Den 0 2708 2662 := @join r0809Packed 809 r0809Den 0 1536 1172 1313 1349 r0809S0N1536 r0809S1536N1172
theorem r0809 : (∑ j : Row, |coeff 809 j|) ≤ 8/10^11 :=
  close_row 809 (p:=r0809Packed) (d:=r0809Den) (b:=2662) r0809Bits r0809Scale (by decide) r0809S0N2708
#print axioms r0809
end HopfSpec.MixedReport.FrozenRows.RowBatch
