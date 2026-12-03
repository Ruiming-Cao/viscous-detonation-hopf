import Round2uBatch0319P0
import Round2uBatch0319P1
import Round2uBatch0319P2
import Round2uBatch0319P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0319S0N1536 : Budget r0319Packed 319 r0319Den 0 1536 1278 := @join r0319Packed 319 r0319Den 0 768 768 492 786 r0319Part0 r0319Part1
private theorem r0319S1536N1172 : Budget r0319Packed 319 r0319Den 1536 1172 775 := @join r0319Packed 319 r0319Den 1536 768 404 750 25 r0319Part2 r0319Part3
private theorem r0319S0N2708 : Budget r0319Packed 319 r0319Den 0 2708 2053 := @join r0319Packed 319 r0319Den 0 1536 1172 1278 775 r0319S0N1536 r0319S1536N1172
theorem r0319 : (∑ j : Row, |coeff 319 j|) ≤ 8/10^11 :=
  close_row 319 (p:=r0319Packed) (d:=r0319Den) (b:=2053) r0319Bits r0319Scale (by decide) r0319S0N2708
#print axioms r0319
end HopfSpec.MixedReport.FrozenRows.RowBatch
