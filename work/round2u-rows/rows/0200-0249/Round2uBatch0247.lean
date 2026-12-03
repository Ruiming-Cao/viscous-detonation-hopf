import Round2uBatch0247P0
import Round2uBatch0247P1
import Round2uBatch0247P2
import Round2uBatch0247P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0247S0N1536 : Budget r0247Packed 247 r0247Den 0 1536 1291 := @join r0247Packed 247 r0247Den 0 768 768 556 735 r0247Part0 r0247Part1
private theorem r0247S1536N1172 : Budget r0247Packed 247 r0247Den 1536 1172 805 := @join r0247Packed 247 r0247Den 1536 768 404 780 25 r0247Part2 r0247Part3
private theorem r0247S0N2708 : Budget r0247Packed 247 r0247Den 0 2708 2096 := @join r0247Packed 247 r0247Den 0 1536 1172 1291 805 r0247S0N1536 r0247S1536N1172
theorem r0247 : (∑ j : Row, |coeff 247 j|) ≤ 8/10^11 :=
  close_row 247 (p:=r0247Packed) (d:=r0247Den) (b:=2096) r0247Bits r0247Scale (by decide) r0247S0N2708
#print axioms r0247
end HopfSpec.MixedReport.FrozenRows.RowBatch
