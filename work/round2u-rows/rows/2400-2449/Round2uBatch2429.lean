import Round2uBatch2429P0
import Round2uBatch2429P1
import Round2uBatch2429P2
import Round2uBatch2429P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2429S0N1536 : Budget r2429Packed 2429 r2429Den 0 1536 96 := @join r2429Packed 2429 r2429Den 0 768 768 48 48 r2429Part0 r2429Part1
private theorem r2429S1536N1172 : Budget r2429Packed 2429 r2429Den 1536 1172 2089 := @join r2429Packed 2429 r2429Den 1536 768 404 48 2041 r2429Part2 r2429Part3
private theorem r2429S0N2708 : Budget r2429Packed 2429 r2429Den 0 2708 2185 := @join r2429Packed 2429 r2429Den 0 1536 1172 96 2089 r2429S0N1536 r2429S1536N1172
theorem r2429 : (∑ j : Row, |coeff 2429 j|) ≤ 8/10^11 :=
  close_row 2429 (p:=r2429Packed) (d:=r2429Den) (b:=2185) r2429Bits r2429Scale (by decide) r2429S0N2708
#print axioms r2429
end HopfSpec.MixedReport.FrozenRows.RowBatch
