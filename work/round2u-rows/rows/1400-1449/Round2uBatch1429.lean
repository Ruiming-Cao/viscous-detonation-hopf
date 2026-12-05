import Round2uBatch1429P0
import Round2uBatch1429P1
import Round2uBatch1429P2
import Round2uBatch1429P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1429S0N1536 : Budget r1429Packed 1429 r1429Den 0 1536 307 := @join r1429Packed 1429 r1429Den 0 768 768 48 259 r1429Part0 r1429Part1
private theorem r1429S1536N1172 : Budget r1429Packed 1429 r1429Den 1536 1172 1444 := @join r1429Packed 1429 r1429Den 1536 768 404 1419 25 r1429Part2 r1429Part3
private theorem r1429S0N2708 : Budget r1429Packed 1429 r1429Den 0 2708 1751 := @join r1429Packed 1429 r1429Den 0 1536 1172 307 1444 r1429S0N1536 r1429S1536N1172
theorem r1429 : (∑ j : Row, |coeff 1429 j|) ≤ 8/10^11 :=
  close_row 1429 (p:=r1429Packed) (d:=r1429Den) (b:=1751) r1429Bits r1429Scale (by decide) r1429S0N2708
#print axioms r1429
end HopfSpec.MixedReport.FrozenRows.RowBatch
