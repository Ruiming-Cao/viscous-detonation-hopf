import Round2uBatch1192P0
import Round2uBatch1192P1
import Round2uBatch1192P2
import Round2uBatch1192P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1192S0N1536 : Budget r1192Packed 1192 r1192Den 0 1536 366 := @join r1192Packed 1192 r1192Den 0 768 768 48 318 r1192Part0 r1192Part1
private theorem r1192S1536N1172 : Budget r1192Packed 1192 r1192Den 1536 1172 604 := @join r1192Packed 1192 r1192Den 1536 768 404 579 25 r1192Part2 r1192Part3
private theorem r1192S0N2708 : Budget r1192Packed 1192 r1192Den 0 2708 970 := @join r1192Packed 1192 r1192Den 0 1536 1172 366 604 r1192S0N1536 r1192S1536N1172
theorem r1192 : (∑ j : Row, |coeff 1192 j|) ≤ 8/10^11 :=
  close_row 1192 (p:=r1192Packed) (d:=r1192Den) (b:=970) r1192Bits r1192Scale (by decide) r1192S0N2708
#print axioms r1192
end HopfSpec.MixedReport.FrozenRows.RowBatch
