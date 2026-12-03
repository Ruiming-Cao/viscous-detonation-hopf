import Round2uBatch0190P0
import Round2uBatch0190P1
import Round2uBatch0190P2
import Round2uBatch0190P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0190S0N1536 : Budget r0190Packed 190 r0190Den 0 1536 4123 := @join r0190Packed 190 r0190Den 0 768 768 1806 2317 r0190Part0 r0190Part1
private theorem r0190S1536N1172 : Budget r0190Packed 190 r0190Den 1536 1172 2241 := @join r0190Packed 190 r0190Den 1536 768 404 2215 26 r0190Part2 r0190Part3
private theorem r0190S0N2708 : Budget r0190Packed 190 r0190Den 0 2708 6364 := @join r0190Packed 190 r0190Den 0 1536 1172 4123 2241 r0190S0N1536 r0190S1536N1172
theorem r0190 : (∑ j : Row, |coeff 190 j|) ≤ 8/10^11 :=
  close_row 190 (p:=r0190Packed) (d:=r0190Den) (b:=6364) r0190Bits r0190Scale (by decide) r0190S0N2708
#print axioms r0190
end HopfSpec.MixedReport.FrozenRows.RowBatch
