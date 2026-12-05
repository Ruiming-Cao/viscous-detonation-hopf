import Round2uBatch1327P0
import Round2uBatch1327P1
import Round2uBatch1327P2
import Round2uBatch1327P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1327S0N1536 : Budget r1327Packed 1327 r1327Den 0 1536 332 := @join r1327Packed 1327 r1327Den 0 768 768 48 284 r1327Part0 r1327Part1
private theorem r1327S1536N1172 : Budget r1327Packed 1327 r1327Den 1536 1172 851 := @join r1327Packed 1327 r1327Den 1536 768 404 826 25 r1327Part2 r1327Part3
private theorem r1327S0N2708 : Budget r1327Packed 1327 r1327Den 0 2708 1183 := @join r1327Packed 1327 r1327Den 0 1536 1172 332 851 r1327S0N1536 r1327S1536N1172
theorem r1327 : (∑ j : Row, |coeff 1327 j|) ≤ 8/10^11 :=
  close_row 1327 (p:=r1327Packed) (d:=r1327Den) (b:=1183) r1327Bits r1327Scale (by decide) r1327S0N2708
#print axioms r1327
end HopfSpec.MixedReport.FrozenRows.RowBatch
