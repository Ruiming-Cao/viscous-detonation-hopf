import Round2uBatch2086P0
import Round2uBatch2086P1
import Round2uBatch2086P2
import Round2uBatch2086P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2086S0N1536 : Budget r2086Packed 2086 r2086Den 0 1536 96 := @join r2086Packed 2086 r2086Den 0 768 768 48 48 r2086Part0 r2086Part1
private theorem r2086S1536N1172 : Budget r2086Packed 2086 r2086Den 1536 1172 471 := @join r2086Packed 2086 r2086Den 1536 768 404 446 25 r2086Part2 r2086Part3
private theorem r2086S0N2708 : Budget r2086Packed 2086 r2086Den 0 2708 567 := @join r2086Packed 2086 r2086Den 0 1536 1172 96 471 r2086S0N1536 r2086S1536N1172
theorem r2086 : (∑ j : Row, |coeff 2086 j|) ≤ 8/10^11 :=
  close_row 2086 (p:=r2086Packed) (d:=r2086Den) (b:=567) r2086Bits r2086Scale (by decide) r2086S0N2708
#print axioms r2086
end HopfSpec.MixedReport.FrozenRows.RowBatch
