import Round2uBatch0604P0
import Round2uBatch0604P1
import Round2uBatch0604P2
import Round2uBatch0604P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0604S0N1536 : Budget r0604Packed 604 r0604Den 0 1536 731 := @join r0604Packed 604 r0604Den 0 768 768 160 571 r0604Part0 r0604Part1
private theorem r0604S1536N1172 : Budget r0604Packed 604 r0604Den 1536 1172 603 := @join r0604Packed 604 r0604Den 1536 768 404 578 25 r0604Part2 r0604Part3
private theorem r0604S0N2708 : Budget r0604Packed 604 r0604Den 0 2708 1334 := @join r0604Packed 604 r0604Den 0 1536 1172 731 603 r0604S0N1536 r0604S1536N1172
theorem r0604 : (∑ j : Row, |coeff 604 j|) ≤ 8/10^11 :=
  close_row 604 (p:=r0604Packed) (d:=r0604Den) (b:=1334) r0604Bits r0604Scale (by decide) r0604S0N2708
#print axioms r0604
end HopfSpec.MixedReport.FrozenRows.RowBatch
