import Round2uBatch0195P0
import Round2uBatch0195P1
import Round2uBatch0195P2
import Round2uBatch0195P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0195S0N1536 : Budget r0195Packed 195 r0195Den 0 1536 1366 := @join r0195Packed 195 r0195Den 0 768 768 605 761 r0195Part0 r0195Part1
private theorem r0195S1536N1172 : Budget r0195Packed 195 r0195Den 1536 1172 802 := @join r0195Packed 195 r0195Den 1536 768 404 777 25 r0195Part2 r0195Part3
private theorem r0195S0N2708 : Budget r0195Packed 195 r0195Den 0 2708 2168 := @join r0195Packed 195 r0195Den 0 1536 1172 1366 802 r0195S0N1536 r0195S1536N1172
theorem r0195 : (∑ j : Row, |coeff 195 j|) ≤ 8/10^11 :=
  close_row 195 (p:=r0195Packed) (d:=r0195Den) (b:=2168) r0195Bits r0195Scale (by decide) r0195S0N2708
#print axioms r0195
end HopfSpec.MixedReport.FrozenRows.RowBatch
