import Round2uBatch0951P0
import Round2uBatch0951P1
import Round2uBatch0951P2
import Round2uBatch0951P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0951S0N1536 : Budget r0951Packed 951 r0951Den 0 1536 697 := @join r0951Packed 951 r0951Den 0 768 768 48 649 r0951Part0 r0951Part1
private theorem r0951S1536N1172 : Budget r0951Packed 951 r0951Den 1536 1172 753 := @join r0951Packed 951 r0951Den 1536 768 404 728 25 r0951Part2 r0951Part3
private theorem r0951S0N2708 : Budget r0951Packed 951 r0951Den 0 2708 1450 := @join r0951Packed 951 r0951Den 0 1536 1172 697 753 r0951S0N1536 r0951S1536N1172
theorem r0951 : (∑ j : Row, |coeff 951 j|) ≤ 8/10^11 :=
  close_row 951 (p:=r0951Packed) (d:=r0951Den) (b:=1450) r0951Bits r0951Scale (by decide) r0951S0N2708
#print axioms r0951
end HopfSpec.MixedReport.FrozenRows.RowBatch
