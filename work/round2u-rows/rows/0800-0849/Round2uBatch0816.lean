import Round2uBatch0816P0
import Round2uBatch0816P1
import Round2uBatch0816P2
import Round2uBatch0816P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0816S0N1536 : Budget r0816Packed 816 r0816Den 0 1536 591 := @join r0816Packed 816 r0816Den 0 768 768 48 543 r0816Part0 r0816Part1
private theorem r0816S1536N1172 : Budget r0816Packed 816 r0816Den 1536 1172 610 := @join r0816Packed 816 r0816Den 1536 768 404 585 25 r0816Part2 r0816Part3
private theorem r0816S0N2708 : Budget r0816Packed 816 r0816Den 0 2708 1201 := @join r0816Packed 816 r0816Den 0 1536 1172 591 610 r0816S0N1536 r0816S1536N1172
theorem r0816 : (∑ j : Row, |coeff 816 j|) ≤ 8/10^11 :=
  close_row 816 (p:=r0816Packed) (d:=r0816Den) (b:=1201) r0816Bits r0816Scale (by decide) r0816S0N2708
#print axioms r0816
end HopfSpec.MixedReport.FrozenRows.RowBatch
