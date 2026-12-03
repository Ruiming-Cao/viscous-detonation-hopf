import Round2uBatch0334P0
import Round2uBatch0334P1
import Round2uBatch0334P2
import Round2uBatch0334P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0334S0N1536 : Budget r0334Packed 334 r0334Den 0 1536 3730 := @join r0334Packed 334 r0334Den 0 768 768 1327 2403 r0334Part0 r0334Part1
private theorem r0334S1536N1172 : Budget r0334Packed 334 r0334Den 1536 1172 2403 := @join r0334Packed 334 r0334Den 1536 768 404 2378 25 r0334Part2 r0334Part3
private theorem r0334S0N2708 : Budget r0334Packed 334 r0334Den 0 2708 6133 := @join r0334Packed 334 r0334Den 0 1536 1172 3730 2403 r0334S0N1536 r0334S1536N1172
theorem r0334 : (∑ j : Row, |coeff 334 j|) ≤ 8/10^11 :=
  close_row 334 (p:=r0334Packed) (d:=r0334Den) (b:=6133) r0334Bits r0334Scale (by decide) r0334S0N2708
#print axioms r0334
end HopfSpec.MixedReport.FrozenRows.RowBatch
