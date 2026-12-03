import Round2uBatch0140P0
import Round2uBatch0140P1
import Round2uBatch0140P2
import Round2uBatch0140P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0140S0N1536 : Budget r0140Packed 140 r0140Den 0 1536 1034 := @join r0140Packed 140 r0140Den 0 768 768 453 581 r0140Part0 r0140Part1
private theorem r0140S1536N1172 : Budget r0140Packed 140 r0140Den 1536 1172 578 := @join r0140Packed 140 r0140Den 1536 768 404 553 25 r0140Part2 r0140Part3
private theorem r0140S0N2708 : Budget r0140Packed 140 r0140Den 0 2708 1612 := @join r0140Packed 140 r0140Den 0 1536 1172 1034 578 r0140S0N1536 r0140S1536N1172
theorem r0140 : (∑ j : Row, |coeff 140 j|) ≤ 8/10^11 :=
  close_row 140 (p:=r0140Packed) (d:=r0140Den) (b:=1612) r0140Bits r0140Scale (by decide) r0140S0N2708
#print axioms r0140
end HopfSpec.MixedReport.FrozenRows.RowBatch
