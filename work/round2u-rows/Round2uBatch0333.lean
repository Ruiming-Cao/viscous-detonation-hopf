import Round2uBatch0333P0
import Round2uBatch0333P1
import Round2uBatch0333P2
import Round2uBatch0333P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0333S0N1536 : Budget r0333Packed 333 r0333Den 0 1536 2062 := @join r0333Packed 333 r0333Den 0 768 768 748 1314 r0333Part0 r0333Part1
private theorem r0333S1536N1172 : Budget r0333Packed 333 r0333Den 1536 1172 1295 := @join r0333Packed 333 r0333Den 1536 768 404 1270 25 r0333Part2 r0333Part3
private theorem r0333S0N2708 : Budget r0333Packed 333 r0333Den 0 2708 3357 := @join r0333Packed 333 r0333Den 0 1536 1172 2062 1295 r0333S0N1536 r0333S1536N1172
theorem r0333 : (∑ j : Row, |coeff 333 j|) ≤ 8/10^11 :=
  close_row 333 (p:=r0333Packed) (d:=r0333Den) (b:=3357) r0333Bits r0333Scale (by decide) r0333S0N2708
#print axioms r0333
end HopfSpec.MixedReport.FrozenRows.RowBatch
