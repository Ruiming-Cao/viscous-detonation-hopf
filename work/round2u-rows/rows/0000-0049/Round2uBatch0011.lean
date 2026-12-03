import Round2uBatch0011P0
import Round2uBatch0011P1
import Round2uBatch0011P2
import Round2uBatch0011P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0011S0N1536 : Budget r0011Packed 11 r0011Den 0 1536 1470 := @join r0011Packed 11 r0011Den 0 768 768 715 755 r0011Part0 r0011Part1
private theorem r0011S1536N1172 : Budget r0011Packed 11 r0011Den 1536 1172 784 := @join r0011Packed 11 r0011Den 1536 768 404 759 25 r0011Part2 r0011Part3
private theorem r0011S0N2708 : Budget r0011Packed 11 r0011Den 0 2708 2254 := @join r0011Packed 11 r0011Den 0 1536 1172 1470 784 r0011S0N1536 r0011S1536N1172
theorem r0011 : (∑ j : Row, |coeff 11 j|) ≤ 8/10^11 :=
  close_row 11 (p:=r0011Packed) (d:=r0011Den) (b:=2254) r0011Bits r0011Scale (by decide) r0011S0N2708
#print axioms r0011
end HopfSpec.MixedReport.FrozenRows.RowBatch
