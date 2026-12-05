import Round2uBatch1577P0
import Round2uBatch1577P1
import Round2uBatch1577P2
import Round2uBatch1577P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1577S0N1536 : Budget r1577Packed 1577 r1577Den 0 1536 96 := @join r1577Packed 1577 r1577Den 0 768 768 48 48 r1577Part0 r1577Part1
private theorem r1577S1536N1172 : Budget r1577Packed 1577 r1577Den 1536 1172 1276 := @join r1577Packed 1577 r1577Den 1536 768 404 1251 25 r1577Part2 r1577Part3
private theorem r1577S0N2708 : Budget r1577Packed 1577 r1577Den 0 2708 1372 := @join r1577Packed 1577 r1577Den 0 1536 1172 96 1276 r1577S0N1536 r1577S1536N1172
theorem r1577 : (∑ j : Row, |coeff 1577 j|) ≤ 8/10^11 :=
  close_row 1577 (p:=r1577Packed) (d:=r1577Den) (b:=1372) r1577Bits r1577Scale (by decide) r1577S0N2708
#print axioms r1577
end HopfSpec.MixedReport.FrozenRows.RowBatch
