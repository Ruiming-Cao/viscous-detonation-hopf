import Round2uBatch2114P0
import Round2uBatch2114P1
import Round2uBatch2114P2
import Round2uBatch2114P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2114S0N1536 : Budget r2114Packed 2114 r2114Den 0 1536 96 := @join r2114Packed 2114 r2114Den 0 768 768 48 48 r2114Part0 r2114Part1
private theorem r2114S1536N1172 : Budget r2114Packed 2114 r2114Den 1536 1172 405 := @join r2114Packed 2114 r2114Den 1536 768 404 380 25 r2114Part2 r2114Part3
private theorem r2114S0N2708 : Budget r2114Packed 2114 r2114Den 0 2708 501 := @join r2114Packed 2114 r2114Den 0 1536 1172 96 405 r2114S0N1536 r2114S1536N1172
theorem r2114 : (∑ j : Row, |coeff 2114 j|) ≤ 8/10^11 :=
  close_row 2114 (p:=r2114Packed) (d:=r2114Den) (b:=501) r2114Bits r2114Scale (by decide) r2114S0N2708
#print axioms r2114
end HopfSpec.MixedReport.FrozenRows.RowBatch
