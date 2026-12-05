import Round2uBatch2284P0
import Round2uBatch2284P1
import Round2uBatch2284P2
import Round2uBatch2284P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2284S0N1536 : Budget r2284Packed 2284 r2284Den 0 1536 96 := @join r2284Packed 2284 r2284Den 0 768 768 48 48 r2284Part0 r2284Part1
private theorem r2284S1536N1172 : Budget r2284Packed 2284 r2284Den 1536 1172 123 := @join r2284Packed 2284 r2284Den 1536 768 404 69 54 r2284Part2 r2284Part3
private theorem r2284S0N2708 : Budget r2284Packed 2284 r2284Den 0 2708 219 := @join r2284Packed 2284 r2284Den 0 1536 1172 96 123 r2284S0N1536 r2284S1536N1172
theorem r2284 : (∑ j : Row, |coeff 2284 j|) ≤ 8/10^11 :=
  close_row 2284 (p:=r2284Packed) (d:=r2284Den) (b:=219) r2284Bits r2284Scale (by decide) r2284S0N2708
#print axioms r2284
end HopfSpec.MixedReport.FrozenRows.RowBatch
