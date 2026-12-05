import Round2uBatch2360P0
import Round2uBatch2360P1
import Round2uBatch2360P2
import Round2uBatch2360P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2360S0N1536 : Budget r2360Packed 2360 r2360Den 0 1536 96 := @join r2360Packed 2360 r2360Den 0 768 768 48 48 r2360Part0 r2360Part1
private theorem r2360S1536N1172 : Budget r2360Packed 2360 r2360Den 1536 1172 261 := @join r2360Packed 2360 r2360Den 1536 768 404 48 213 r2360Part2 r2360Part3
private theorem r2360S0N2708 : Budget r2360Packed 2360 r2360Den 0 2708 357 := @join r2360Packed 2360 r2360Den 0 1536 1172 96 261 r2360S0N1536 r2360S1536N1172
theorem r2360 : (∑ j : Row, |coeff 2360 j|) ≤ 8/10^11 :=
  close_row 2360 (p:=r2360Packed) (d:=r2360Den) (b:=357) r2360Bits r2360Scale (by decide) r2360S0N2708
#print axioms r2360
end HopfSpec.MixedReport.FrozenRows.RowBatch
