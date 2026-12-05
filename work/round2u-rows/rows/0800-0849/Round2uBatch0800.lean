import Round2uBatch0800P0
import Round2uBatch0800P1
import Round2uBatch0800P2
import Round2uBatch0800P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0800S0N1536 : Budget r0800Packed 800 r0800Den 0 1536 591 := @join r0800Packed 800 r0800Den 0 768 768 48 543 r0800Part0 r0800Part1
private theorem r0800S1536N1172 : Budget r0800Packed 800 r0800Den 1536 1172 595 := @join r0800Packed 800 r0800Den 1536 768 404 570 25 r0800Part2 r0800Part3
private theorem r0800S0N2708 : Budget r0800Packed 800 r0800Den 0 2708 1186 := @join r0800Packed 800 r0800Den 0 1536 1172 591 595 r0800S0N1536 r0800S1536N1172
theorem r0800 : (∑ j : Row, |coeff 800 j|) ≤ 8/10^11 :=
  close_row 800 (p:=r0800Packed) (d:=r0800Den) (b:=1186) r0800Bits r0800Scale (by decide) r0800S0N2708
#print axioms r0800
end HopfSpec.MixedReport.FrozenRows.RowBatch
