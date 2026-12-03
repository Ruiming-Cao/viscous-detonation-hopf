import Round2uBatch0015P0
import Round2uBatch0015P1
import Round2uBatch0015P2
import Round2uBatch0015P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0015S0N1536 : Budget r0015Packed 15 r0015Den 0 1536 1464 := @join r0015Packed 15 r0015Den 0 768 768 736 728 r0015Part0 r0015Part1
private theorem r0015S1536N1172 : Budget r0015Packed 15 r0015Den 1536 1172 776 := @join r0015Packed 15 r0015Den 1536 768 404 751 25 r0015Part2 r0015Part3
private theorem r0015S0N2708 : Budget r0015Packed 15 r0015Den 0 2708 2240 := @join r0015Packed 15 r0015Den 0 1536 1172 1464 776 r0015S0N1536 r0015S1536N1172
theorem r0015 : (∑ j : Row, |coeff 15 j|) ≤ 8/10^11 :=
  close_row 15 (p:=r0015Packed) (d:=r0015Den) (b:=2240) r0015Bits r0015Scale (by decide) r0015S0N2708
#print axioms r0015
end HopfSpec.MixedReport.FrozenRows.RowBatch
