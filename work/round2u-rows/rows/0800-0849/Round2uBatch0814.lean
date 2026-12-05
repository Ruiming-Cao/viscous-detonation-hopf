import Round2uBatch0814P0
import Round2uBatch0814P1
import Round2uBatch0814P2
import Round2uBatch0814P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0814S0N1536 : Budget r0814Packed 814 r0814Den 0 1536 2180 := @join r0814Packed 814 r0814Den 0 768 768 48 2132 r0814Part0 r0814Part1
private theorem r0814S1536N1172 : Budget r0814Packed 814 r0814Den 1536 1172 2377 := @join r0814Packed 814 r0814Den 1536 768 404 2352 25 r0814Part2 r0814Part3
private theorem r0814S0N2708 : Budget r0814Packed 814 r0814Den 0 2708 4557 := @join r0814Packed 814 r0814Den 0 1536 1172 2180 2377 r0814S0N1536 r0814S1536N1172
theorem r0814 : (∑ j : Row, |coeff 814 j|) ≤ 8/10^11 :=
  close_row 814 (p:=r0814Packed) (d:=r0814Den) (b:=4557) r0814Bits r0814Scale (by decide) r0814S0N2708
#print axioms r0814
end HopfSpec.MixedReport.FrozenRows.RowBatch
