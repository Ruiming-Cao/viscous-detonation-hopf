import Round2uBatch1186P0
import Round2uBatch1186P1
import Round2uBatch1186P2
import Round2uBatch1186P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1186S0N1536 : Budget r1186Packed 1186 r1186Den 0 1536 1157 := @join r1186Packed 1186 r1186Den 0 768 768 48 1109 r1186Part0 r1186Part1
private theorem r1186S1536N1172 : Budget r1186Packed 1186 r1186Den 1536 1172 2425 := @join r1186Packed 1186 r1186Den 1536 768 404 2399 26 r1186Part2 r1186Part3
private theorem r1186S0N2708 : Budget r1186Packed 1186 r1186Den 0 2708 3582 := @join r1186Packed 1186 r1186Den 0 1536 1172 1157 2425 r1186S0N1536 r1186S1536N1172
theorem r1186 : (∑ j : Row, |coeff 1186 j|) ≤ 8/10^11 :=
  close_row 1186 (p:=r1186Packed) (d:=r1186Den) (b:=3582) r1186Bits r1186Scale (by decide) r1186S0N2708
#print axioms r1186
end HopfSpec.MixedReport.FrozenRows.RowBatch
