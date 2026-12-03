import Round2uBatch0574P0
import Round2uBatch0574P1
import Round2uBatch0574P2
import Round2uBatch0574P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0574S0N1536 : Budget r0574Packed 574 r0574Den 0 1536 3044 := @join r0574Packed 574 r0574Den 0 768 768 645 2399 r0574Part0 r0574Part1
private theorem r0574S1536N1172 : Budget r0574Packed 574 r0574Den 1536 1172 2303 := @join r0574Packed 574 r0574Den 1536 768 404 2278 25 r0574Part2 r0574Part3
private theorem r0574S0N2708 : Budget r0574Packed 574 r0574Den 0 2708 5347 := @join r0574Packed 574 r0574Den 0 1536 1172 3044 2303 r0574S0N1536 r0574S1536N1172
theorem r0574 : (∑ j : Row, |coeff 574 j|) ≤ 8/10^11 :=
  close_row 574 (p:=r0574Packed) (d:=r0574Den) (b:=5347) r0574Bits r0574Scale (by decide) r0574S0N2708
#print axioms r0574
end HopfSpec.MixedReport.FrozenRows.RowBatch
