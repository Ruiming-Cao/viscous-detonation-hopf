import Round2uBatch0238P0
import Round2uBatch0238P1
import Round2uBatch0238P2
import Round2uBatch0238P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0238S0N1536 : Budget r0238Packed 238 r0238Den 0 1536 3959 := @join r0238Packed 238 r0238Den 0 768 768 1655 2304 r0238Part0 r0238Part1
private theorem r0238S1536N1172 : Budget r0238Packed 238 r0238Den 1536 1172 2227 := @join r0238Packed 238 r0238Den 1536 768 404 2202 25 r0238Part2 r0238Part3
private theorem r0238S0N2708 : Budget r0238Packed 238 r0238Den 0 2708 6186 := @join r0238Packed 238 r0238Den 0 1536 1172 3959 2227 r0238S0N1536 r0238S1536N1172
theorem r0238 : (∑ j : Row, |coeff 238 j|) ≤ 8/10^11 :=
  close_row 238 (p:=r0238Packed) (d:=r0238Den) (b:=6186) r0238Bits r0238Scale (by decide) r0238S0N2708
#print axioms r0238
end HopfSpec.MixedReport.FrozenRows.RowBatch
