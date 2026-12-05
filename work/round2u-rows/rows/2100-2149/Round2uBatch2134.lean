import Round2uBatch2134P0
import Round2uBatch2134P1
import Round2uBatch2134P2
import Round2uBatch2134P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2134S0N1536 : Budget r2134Packed 2134 r2134Den 0 1536 96 := @join r2134Packed 2134 r2134Den 0 768 768 48 48 r2134Part0 r2134Part1
private theorem r2134S1536N1172 : Budget r2134Packed 2134 r2134Den 1536 1172 299 := @join r2134Packed 2134 r2134Den 1536 768 404 274 25 r2134Part2 r2134Part3
private theorem r2134S0N2708 : Budget r2134Packed 2134 r2134Den 0 2708 395 := @join r2134Packed 2134 r2134Den 0 1536 1172 96 299 r2134S0N1536 r2134S1536N1172
theorem r2134 : (∑ j : Row, |coeff 2134 j|) ≤ 8/10^11 :=
  close_row 2134 (p:=r2134Packed) (d:=r2134Den) (b:=395) r2134Bits r2134Scale (by decide) r2134S0N2708
#print axioms r2134
end HopfSpec.MixedReport.FrozenRows.RowBatch
