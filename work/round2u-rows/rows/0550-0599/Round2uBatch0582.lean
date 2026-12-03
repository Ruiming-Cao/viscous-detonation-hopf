import Round2uBatch0582P0
import Round2uBatch0582P1
import Round2uBatch0582P2
import Round2uBatch0582P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0582S0N1536 : Budget r0582Packed 582 r0582Den 0 1536 2978 := @join r0582Packed 582 r0582Den 0 768 768 608 2370 r0582Part0 r0582Part1
private theorem r0582S1536N1172 : Budget r0582Packed 582 r0582Den 1536 1172 2340 := @join r0582Packed 582 r0582Den 1536 768 404 2315 25 r0582Part2 r0582Part3
private theorem r0582S0N2708 : Budget r0582Packed 582 r0582Den 0 2708 5318 := @join r0582Packed 582 r0582Den 0 1536 1172 2978 2340 r0582S0N1536 r0582S1536N1172
theorem r0582 : (∑ j : Row, |coeff 582 j|) ≤ 8/10^11 :=
  close_row 582 (p:=r0582Packed) (d:=r0582Den) (b:=5318) r0582Bits r0582Scale (by decide) r0582S0N2708
#print axioms r0582
end HopfSpec.MixedReport.FrozenRows.RowBatch
