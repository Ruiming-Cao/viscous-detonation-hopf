import Round2uBatch0890P0
import Round2uBatch0890P1
import Round2uBatch0890P2
import Round2uBatch0890P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0890S0N1536 : Budget r0890Packed 890 r0890Den 0 1536 2066 := @join r0890Packed 890 r0890Den 0 768 768 48 2018 r0890Part0 r0890Part1
private theorem r0890S1536N1172 : Budget r0890Packed 890 r0890Den 1536 1172 2290 := @join r0890Packed 890 r0890Den 1536 768 404 2265 25 r0890Part2 r0890Part3
private theorem r0890S0N2708 : Budget r0890Packed 890 r0890Den 0 2708 4356 := @join r0890Packed 890 r0890Den 0 1536 1172 2066 2290 r0890S0N1536 r0890S1536N1172
theorem r0890 : (∑ j : Row, |coeff 890 j|) ≤ 8/10^11 :=
  close_row 890 (p:=r0890Packed) (d:=r0890Den) (b:=4356) r0890Bits r0890Scale (by decide) r0890S0N2708
#print axioms r0890
end HopfSpec.MixedReport.FrozenRows.RowBatch
