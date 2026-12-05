import Round2uBatch1284P0
import Round2uBatch1284P1
import Round2uBatch1284P2
import Round2uBatch1284P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1284S0N1536 : Budget r1284Packed 1284 r1284Den 0 1536 311 := @join r1284Packed 1284 r1284Den 0 768 768 48 263 r1284Part0 r1284Part1
private theorem r1284S1536N1172 : Budget r1284Packed 1284 r1284Den 1536 1172 622 := @join r1284Packed 1284 r1284Den 1536 768 404 597 25 r1284Part2 r1284Part3
private theorem r1284S0N2708 : Budget r1284Packed 1284 r1284Den 0 2708 933 := @join r1284Packed 1284 r1284Den 0 1536 1172 311 622 r1284S0N1536 r1284S1536N1172
theorem r1284 : (∑ j : Row, |coeff 1284 j|) ≤ 8/10^11 :=
  close_row 1284 (p:=r1284Packed) (d:=r1284Den) (b:=933) r1284Bits r1284Scale (by decide) r1284S0N2708
#print axioms r1284
end HopfSpec.MixedReport.FrozenRows.RowBatch
