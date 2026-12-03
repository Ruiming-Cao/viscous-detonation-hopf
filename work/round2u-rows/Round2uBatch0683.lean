import Round2uBatch0683P0
import Round2uBatch0683P1
import Round2uBatch0683P2
import Round2uBatch0683P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0683S0N1536 : Budget r0683Packed 683 r0683Den 0 1536 931 := @join r0683Packed 683 r0683Den 0 768 768 175 756 r0683Part0 r0683Part1
private theorem r0683S1536N1172 : Budget r0683Packed 683 r0683Den 1536 1172 809 := @join r0683Packed 683 r0683Den 1536 768 404 784 25 r0683Part2 r0683Part3
private theorem r0683S0N2708 : Budget r0683Packed 683 r0683Den 0 2708 1740 := @join r0683Packed 683 r0683Den 0 1536 1172 931 809 r0683S0N1536 r0683S1536N1172
theorem r0683 : (∑ j : Row, |coeff 683 j|) ≤ 8/10^11 :=
  close_row 683 (p:=r0683Packed) (d:=r0683Den) (b:=1740) r0683Bits r0683Scale (by decide) r0683S0N2708
#print axioms r0683
end HopfSpec.MixedReport.FrozenRows.RowBatch
