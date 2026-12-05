import Round2uBatch2374P0
import Round2uBatch2374P1
import Round2uBatch2374P2
import Round2uBatch2374P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2374S0N1536 : Budget r2374Packed 2374 r2374Den 0 1536 96 := @join r2374Packed 2374 r2374Den 0 768 768 48 48 r2374Part0 r2374Part1
private theorem r2374S1536N1172 : Budget r2374Packed 2374 r2374Den 1536 1172 1130 := @join r2374Packed 2374 r2374Den 1536 768 404 48 1082 r2374Part2 r2374Part3
private theorem r2374S0N2708 : Budget r2374Packed 2374 r2374Den 0 2708 1226 := @join r2374Packed 2374 r2374Den 0 1536 1172 96 1130 r2374S0N1536 r2374S1536N1172
theorem r2374 : (∑ j : Row, |coeff 2374 j|) ≤ 8/10^11 :=
  close_row 2374 (p:=r2374Packed) (d:=r2374Den) (b:=1226) r2374Bits r2374Scale (by decide) r2374S0N2708
#print axioms r2374
end HopfSpec.MixedReport.FrozenRows.RowBatch
