import Round2uBatch1535P0
import Round2uBatch1535P1
import Round2uBatch1535P2
import Round2uBatch1535P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1535S0N1536 : Budget r1535Packed 1535 r1535Den 0 1536 126 := @join r1535Packed 1535 r1535Den 0 768 768 48 78 r1535Part0 r1535Part1
private theorem r1535S1536N1172 : Budget r1535Packed 1535 r1535Den 1536 1172 794 := @join r1535Packed 1535 r1535Den 1536 768 404 769 25 r1535Part2 r1535Part3
private theorem r1535S0N2708 : Budget r1535Packed 1535 r1535Den 0 2708 920 := @join r1535Packed 1535 r1535Den 0 1536 1172 126 794 r1535S0N1536 r1535S1536N1172
theorem r1535 : (∑ j : Row, |coeff 1535 j|) ≤ 8/10^11 :=
  close_row 1535 (p:=r1535Packed) (d:=r1535Den) (b:=920) r1535Bits r1535Scale (by decide) r1535S0N2708
#print axioms r1535
end HopfSpec.MixedReport.FrozenRows.RowBatch
