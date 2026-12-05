import Round2uBatch2192P0
import Round2uBatch2192P1
import Round2uBatch2192P2
import Round2uBatch2192P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2192S0N1536 : Budget r2192Packed 2192 r2192Den 0 1536 96 := @join r2192Packed 2192 r2192Den 0 768 768 48 48 r2192Part0 r2192Part1
private theorem r2192S1536N1172 : Budget r2192Packed 2192 r2192Den 1536 1172 106 := @join r2192Packed 2192 r2192Den 1536 768 404 81 25 r2192Part2 r2192Part3
private theorem r2192S0N2708 : Budget r2192Packed 2192 r2192Den 0 2708 202 := @join r2192Packed 2192 r2192Den 0 1536 1172 96 106 r2192S0N1536 r2192S1536N1172
theorem r2192 : (∑ j : Row, |coeff 2192 j|) ≤ 8/10^11 :=
  close_row 2192 (p:=r2192Packed) (d:=r2192Den) (b:=202) r2192Bits r2192Scale (by decide) r2192S0N2708
#print axioms r2192
end HopfSpec.MixedReport.FrozenRows.RowBatch
