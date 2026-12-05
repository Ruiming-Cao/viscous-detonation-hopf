import Round2uBatch2097P0
import Round2uBatch2097P1
import Round2uBatch2097P2
import Round2uBatch2097P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2097S0N1536 : Budget r2097Packed 2097 r2097Den 0 1536 96 := @join r2097Packed 2097 r2097Den 0 768 768 48 48 r2097Part0 r2097Part1
private theorem r2097S1536N1172 : Budget r2097Packed 2097 r2097Den 1536 1172 272 := @join r2097Packed 2097 r2097Den 1536 768 404 247 25 r2097Part2 r2097Part3
private theorem r2097S0N2708 : Budget r2097Packed 2097 r2097Den 0 2708 368 := @join r2097Packed 2097 r2097Den 0 1536 1172 96 272 r2097S0N1536 r2097S1536N1172
theorem r2097 : (∑ j : Row, |coeff 2097 j|) ≤ 8/10^11 :=
  close_row 2097 (p:=r2097Packed) (d:=r2097Den) (b:=368) r2097Bits r2097Scale (by decide) r2097S0N2708
#print axioms r2097
end HopfSpec.MixedReport.FrozenRows.RowBatch
