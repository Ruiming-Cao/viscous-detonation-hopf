import Round2uBatch0839P0
import Round2uBatch0839P1
import Round2uBatch0839P2
import Round2uBatch0839P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0839S0N1536 : Budget r0839Packed 839 r0839Den 0 1536 745 := @join r0839Packed 839 r0839Den 0 768 768 48 697 r0839Part0 r0839Part1
private theorem r0839S1536N1172 : Budget r0839Packed 839 r0839Den 1536 1172 796 := @join r0839Packed 839 r0839Den 1536 768 404 771 25 r0839Part2 r0839Part3
private theorem r0839S0N2708 : Budget r0839Packed 839 r0839Den 0 2708 1541 := @join r0839Packed 839 r0839Den 0 1536 1172 745 796 r0839S0N1536 r0839S1536N1172
theorem r0839 : (∑ j : Row, |coeff 839 j|) ≤ 8/10^11 :=
  close_row 839 (p:=r0839Packed) (d:=r0839Den) (b:=1541) r0839Bits r0839Scale (by decide) r0839S0N2708
#print axioms r0839
end HopfSpec.MixedReport.FrozenRows.RowBatch
