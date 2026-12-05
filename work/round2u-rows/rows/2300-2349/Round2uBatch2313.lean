import Round2uBatch2313P0
import Round2uBatch2313P1
import Round2uBatch2313P2
import Round2uBatch2313P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2313S0N1536 : Budget r2313Packed 2313 r2313Den 0 1536 96 := @join r2313Packed 2313 r2313Den 0 768 768 48 48 r2313Part0 r2313Part1
private theorem r2313S1536N1172 : Budget r2313Packed 2313 r2313Den 1536 1172 255 := @join r2313Packed 2313 r2313Den 1536 768 404 51 204 r2313Part2 r2313Part3
private theorem r2313S0N2708 : Budget r2313Packed 2313 r2313Den 0 2708 351 := @join r2313Packed 2313 r2313Den 0 1536 1172 96 255 r2313S0N1536 r2313S1536N1172
theorem r2313 : (∑ j : Row, |coeff 2313 j|) ≤ 8/10^11 :=
  close_row 2313 (p:=r2313Packed) (d:=r2313Den) (b:=351) r2313Bits r2313Scale (by decide) r2313S0N2708
#print axioms r2313
end HopfSpec.MixedReport.FrozenRows.RowBatch
