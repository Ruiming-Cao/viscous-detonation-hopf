import Round2uBatch1801P0
import Round2uBatch1801P1
import Round2uBatch1801P2
import Round2uBatch1801P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1801S0N1536 : Budget r1801Packed 1801 r1801Den 0 1536 96 := @join r1801Packed 1801 r1801Den 0 768 768 48 48 r1801Part0 r1801Part1
private theorem r1801S1536N1172 : Budget r1801Packed 1801 r1801Den 1536 1172 878 := @join r1801Packed 1801 r1801Den 1536 768 404 853 25 r1801Part2 r1801Part3
private theorem r1801S0N2708 : Budget r1801Packed 1801 r1801Den 0 2708 974 := @join r1801Packed 1801 r1801Den 0 1536 1172 96 878 r1801S0N1536 r1801S1536N1172
theorem r1801 : (∑ j : Row, |coeff 1801 j|) ≤ 8/10^11 :=
  close_row 1801 (p:=r1801Packed) (d:=r1801Den) (b:=974) r1801Bits r1801Scale (by decide) r1801S0N2708
#print axioms r1801
end HopfSpec.MixedReport.FrozenRows.RowBatch
