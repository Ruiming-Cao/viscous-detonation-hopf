import Round2uBatch2677P0
import Round2uBatch2677P1
import Round2uBatch2677P2
import Round2uBatch2677P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2677S0N1536 : Budget r2677Packed 2677 r2677Den 0 1536 96 := @join r2677Packed 2677 r2677Den 0 768 768 48 48 r2677Part0 r2677Part1
private theorem r2677S1536N1172 : Budget r2677Packed 2677 r2677Den 1536 1172 1168 := @join r2677Packed 2677 r2677Den 1536 768 404 48 1120 r2677Part2 r2677Part3
private theorem r2677S0N2708 : Budget r2677Packed 2677 r2677Den 0 2708 1264 := @join r2677Packed 2677 r2677Den 0 1536 1172 96 1168 r2677S0N1536 r2677S1536N1172
theorem r2677 : (∑ j : Row, |coeff 2677 j|) ≤ 8/10^11 :=
  close_row 2677 (p:=r2677Packed) (d:=r2677Den) (b:=1264) r2677Bits r2677Scale (by decide) r2677S0N2708
#print axioms r2677
end HopfSpec.MixedReport.FrozenRows.RowBatch
