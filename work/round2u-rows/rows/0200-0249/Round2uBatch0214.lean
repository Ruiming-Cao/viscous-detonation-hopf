import Round2uBatch0214P0
import Round2uBatch0214P1
import Round2uBatch0214P2
import Round2uBatch0214P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0214S0N1536 : Budget r0214Packed 214 r0214Den 0 1536 4047 := @join r0214Packed 214 r0214Den 0 768 768 1716 2331 r0214Part0 r0214Part1
private theorem r0214S1536N1172 : Budget r0214Packed 214 r0214Den 1536 1172 2321 := @join r0214Packed 214 r0214Den 1536 768 404 2296 25 r0214Part2 r0214Part3
private theorem r0214S0N2708 : Budget r0214Packed 214 r0214Den 0 2708 6368 := @join r0214Packed 214 r0214Den 0 1536 1172 4047 2321 r0214S0N1536 r0214S1536N1172
theorem r0214 : (∑ j : Row, |coeff 214 j|) ≤ 8/10^11 :=
  close_row 214 (p:=r0214Packed) (d:=r0214Den) (b:=6368) r0214Bits r0214Scale (by decide) r0214S0N2708
#print axioms r0214
end HopfSpec.MixedReport.FrozenRows.RowBatch
