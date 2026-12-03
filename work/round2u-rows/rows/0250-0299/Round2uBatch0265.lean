import Round2uBatch0265P0
import Round2uBatch0265P1
import Round2uBatch0265P2
import Round2uBatch0265P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0265S0N1536 : Budget r0265Packed 265 r0265Den 0 1536 2170 := @join r0265Packed 265 r0265Den 0 768 768 863 1307 r0265Part0 r0265Part1
private theorem r0265S1536N1172 : Budget r0265Packed 265 r0265Den 1536 1172 1345 := @join r0265Packed 265 r0265Den 1536 768 404 1320 25 r0265Part2 r0265Part3
private theorem r0265S0N2708 : Budget r0265Packed 265 r0265Den 0 2708 3515 := @join r0265Packed 265 r0265Den 0 1536 1172 2170 1345 r0265S0N1536 r0265S1536N1172
theorem r0265 : (∑ j : Row, |coeff 265 j|) ≤ 8/10^11 :=
  close_row 265 (p:=r0265Packed) (d:=r0265Den) (b:=3515) r0265Bits r0265Scale (by decide) r0265S0N2708
#print axioms r0265
end HopfSpec.MixedReport.FrozenRows.RowBatch
