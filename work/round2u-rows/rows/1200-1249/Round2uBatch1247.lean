import Round2uBatch1247P0
import Round2uBatch1247P1
import Round2uBatch1247P2
import Round2uBatch1247P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1247S0N1536 : Budget r1247Packed 1247 r1247Den 0 1536 438 := @join r1247Packed 1247 r1247Den 0 768 768 48 390 r1247Part0 r1247Part1
private theorem r1247S1536N1172 : Budget r1247Packed 1247 r1247Den 1536 1172 804 := @join r1247Packed 1247 r1247Den 1536 768 404 779 25 r1247Part2 r1247Part3
private theorem r1247S0N2708 : Budget r1247Packed 1247 r1247Den 0 2708 1242 := @join r1247Packed 1247 r1247Den 0 1536 1172 438 804 r1247S0N1536 r1247S1536N1172
theorem r1247 : (∑ j : Row, |coeff 1247 j|) ≤ 8/10^11 :=
  close_row 1247 (p:=r1247Packed) (d:=r1247Den) (b:=1242) r1247Bits r1247Scale (by decide) r1247S0N2708
#print axioms r1247
end HopfSpec.MixedReport.FrozenRows.RowBatch
