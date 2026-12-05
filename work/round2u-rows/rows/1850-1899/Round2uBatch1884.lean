import Round2uBatch1884P0
import Round2uBatch1884P1
import Round2uBatch1884P2
import Round2uBatch1884P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1884S0N1536 : Budget r1884Packed 1884 r1884Den 0 1536 96 := @join r1884Packed 1884 r1884Den 0 768 768 48 48 r1884Part0 r1884Part1
private theorem r1884S1536N1172 : Budget r1884Packed 1884 r1884Den 1536 1172 318 := @join r1884Packed 1884 r1884Den 1536 768 404 293 25 r1884Part2 r1884Part3
private theorem r1884S0N2708 : Budget r1884Packed 1884 r1884Den 0 2708 414 := @join r1884Packed 1884 r1884Den 0 1536 1172 96 318 r1884S0N1536 r1884S1536N1172
theorem r1884 : (∑ j : Row, |coeff 1884 j|) ≤ 8/10^11 :=
  close_row 1884 (p:=r1884Packed) (d:=r1884Den) (b:=414) r1884Bits r1884Scale (by decide) r1884S0N2708
#print axioms r1884
end HopfSpec.MixedReport.FrozenRows.RowBatch
