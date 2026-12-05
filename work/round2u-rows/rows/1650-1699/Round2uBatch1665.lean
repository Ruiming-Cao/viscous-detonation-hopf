import Round2uBatch1665P0
import Round2uBatch1665P1
import Round2uBatch1665P2
import Round2uBatch1665P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1665S0N1536 : Budget r1665Packed 1665 r1665Den 0 1536 96 := @join r1665Packed 1665 r1665Den 0 768 768 48 48 r1665Part0 r1665Part1
private theorem r1665S1536N1172 : Budget r1665Packed 1665 r1665Den 1536 1172 1118 := @join r1665Packed 1665 r1665Den 1536 768 404 1093 25 r1665Part2 r1665Part3
private theorem r1665S0N2708 : Budget r1665Packed 1665 r1665Den 0 2708 1214 := @join r1665Packed 1665 r1665Den 0 1536 1172 96 1118 r1665S0N1536 r1665S1536N1172
theorem r1665 : (∑ j : Row, |coeff 1665 j|) ≤ 8/10^11 :=
  close_row 1665 (p:=r1665Packed) (d:=r1665Den) (b:=1214) r1665Bits r1665Scale (by decide) r1665S0N2708
#print axioms r1665
end HopfSpec.MixedReport.FrozenRows.RowBatch
