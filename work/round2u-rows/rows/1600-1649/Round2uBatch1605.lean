import Round2uBatch1605P0
import Round2uBatch1605P1
import Round2uBatch1605P2
import Round2uBatch1605P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1605S0N1536 : Budget r1605Packed 1605 r1605Den 0 1536 96 := @join r1605Packed 1605 r1605Den 0 768 768 48 48 r1605Part0 r1605Part1
private theorem r1605S1536N1172 : Budget r1605Packed 1605 r1605Den 1536 1172 1286 := @join r1605Packed 1605 r1605Den 1536 768 404 1261 25 r1605Part2 r1605Part3
private theorem r1605S0N2708 : Budget r1605Packed 1605 r1605Den 0 2708 1382 := @join r1605Packed 1605 r1605Den 0 1536 1172 96 1286 r1605S0N1536 r1605S1536N1172
theorem r1605 : (∑ j : Row, |coeff 1605 j|) ≤ 8/10^11 :=
  close_row 1605 (p:=r1605Packed) (d:=r1605Den) (b:=1382) r1605Bits r1605Scale (by decide) r1605S0N2708
#print axioms r1605
end HopfSpec.MixedReport.FrozenRows.RowBatch
