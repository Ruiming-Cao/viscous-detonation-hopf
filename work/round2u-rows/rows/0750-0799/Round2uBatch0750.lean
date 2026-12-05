import Round2uBatch0750P0
import Round2uBatch0750P1
import Round2uBatch0750P2
import Round2uBatch0750P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0750S0N1536 : Budget r0750Packed 750 r0750Den 0 1536 2512 := @join r0750Packed 750 r0750Den 0 768 768 148 2364 r0750Part0 r0750Part1
private theorem r0750S1536N1172 : Budget r0750Packed 750 r0750Den 1536 1172 2299 := @join r0750Packed 750 r0750Den 1536 768 404 2274 25 r0750Part2 r0750Part3
private theorem r0750S0N2708 : Budget r0750Packed 750 r0750Den 0 2708 4811 := @join r0750Packed 750 r0750Den 0 1536 1172 2512 2299 r0750S0N1536 r0750S1536N1172
theorem r0750 : (∑ j : Row, |coeff 750 j|) ≤ 8/10^11 :=
  close_row 750 (p:=r0750Packed) (d:=r0750Den) (b:=4811) r0750Bits r0750Scale (by decide) r0750S0N2708
#print axioms r0750
end HopfSpec.MixedReport.FrozenRows.RowBatch
