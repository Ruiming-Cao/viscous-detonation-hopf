import Round2uBatch0151P0
import Round2uBatch0151P1
import Round2uBatch0151P2
import Round2uBatch0151P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0151S0N1536 : Budget r0151Packed 151 r0151Den 0 1536 1394 := @join r0151Packed 151 r0151Den 0 768 768 638 756 r0151Part0 r0151Part1
private theorem r0151S1536N1172 : Budget r0151Packed 151 r0151Den 1536 1172 730 := @join r0151Packed 151 r0151Den 1536 768 404 705 25 r0151Part2 r0151Part3
private theorem r0151S0N2708 : Budget r0151Packed 151 r0151Den 0 2708 2124 := @join r0151Packed 151 r0151Den 0 1536 1172 1394 730 r0151S0N1536 r0151S1536N1172
theorem r0151 : (∑ j : Row, |coeff 151 j|) ≤ 8/10^11 :=
  close_row 151 (p:=r0151Packed) (d:=r0151Den) (b:=2124) r0151Bits r0151Scale (by decide) r0151S0N2708
#print axioms r0151
end HopfSpec.MixedReport.FrozenRows.RowBatch
