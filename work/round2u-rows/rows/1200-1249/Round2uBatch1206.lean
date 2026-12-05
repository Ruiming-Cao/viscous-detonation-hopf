import Round2uBatch1206P0
import Round2uBatch1206P1
import Round2uBatch1206P2
import Round2uBatch1206P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1206S0N1536 : Budget r1206Packed 1206 r1206Den 0 1536 1269 := @join r1206Packed 1206 r1206Den 0 768 768 48 1221 r1206Part0 r1206Part1
private theorem r1206S1536N1172 : Budget r1206Packed 1206 r1206Den 1536 1172 2292 := @join r1206Packed 1206 r1206Den 1536 768 404 2266 26 r1206Part2 r1206Part3
private theorem r1206S0N2708 : Budget r1206Packed 1206 r1206Den 0 2708 3561 := @join r1206Packed 1206 r1206Den 0 1536 1172 1269 2292 r1206S0N1536 r1206S1536N1172
theorem r1206 : (∑ j : Row, |coeff 1206 j|) ≤ 8/10^11 :=
  close_row 1206 (p:=r1206Packed) (d:=r1206Den) (b:=3561) r1206Bits r1206Scale (by decide) r1206S0N2708
#print axioms r1206
end HopfSpec.MixedReport.FrozenRows.RowBatch
