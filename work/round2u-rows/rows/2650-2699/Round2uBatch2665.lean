import Round2uBatch2665P0
import Round2uBatch2665P1
import Round2uBatch2665P2
import Round2uBatch2665P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2665S0N1536 : Budget r2665Packed 2665 r2665Den 0 1536 96 := @join r2665Packed 2665 r2665Den 0 768 768 48 48 r2665Part0 r2665Part1
private theorem r2665S1536N1172 : Budget r2665Packed 2665 r2665Den 1536 1172 1000 := @join r2665Packed 2665 r2665Den 1536 768 404 48 952 r2665Part2 r2665Part3
private theorem r2665S0N2708 : Budget r2665Packed 2665 r2665Den 0 2708 1096 := @join r2665Packed 2665 r2665Den 0 1536 1172 96 1000 r2665S0N1536 r2665S1536N1172
theorem r2665 : (∑ j : Row, |coeff 2665 j|) ≤ 8/10^11 :=
  close_row 2665 (p:=r2665Packed) (d:=r2665Den) (b:=1096) r2665Bits r2665Scale (by decide) r2665S0N2708
#print axioms r2665
end HopfSpec.MixedReport.FrozenRows.RowBatch
