import Round2uBatch2247P0
import Round2uBatch2247P1
import Round2uBatch2247P2
import Round2uBatch2247P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2247S0N1536 : Budget r2247Packed 2247 r2247Den 0 1536 96 := @join r2247Packed 2247 r2247Den 0 768 768 48 48 r2247Part0 r2247Part1
private theorem r2247S1536N1172 : Budget r2247Packed 2247 r2247Den 1536 1172 146 := @join r2247Packed 2247 r2247Den 1536 768 404 110 36 r2247Part2 r2247Part3
private theorem r2247S0N2708 : Budget r2247Packed 2247 r2247Den 0 2708 242 := @join r2247Packed 2247 r2247Den 0 1536 1172 96 146 r2247S0N1536 r2247S1536N1172
theorem r2247 : (∑ j : Row, |coeff 2247 j|) ≤ 8/10^11 :=
  close_row 2247 (p:=r2247Packed) (d:=r2247Den) (b:=242) r2247Bits r2247Scale (by decide) r2247S0N2708
#print axioms r2247
end HopfSpec.MixedReport.FrozenRows.RowBatch
