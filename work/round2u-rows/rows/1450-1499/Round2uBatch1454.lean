import Round2uBatch1454P0
import Round2uBatch1454P1
import Round2uBatch1454P2
import Round2uBatch1454P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1454S0N1536 : Budget r1454Packed 1454 r1454Den 0 1536 438 := @join r1454Packed 1454 r1454Den 0 768 768 48 390 r1454Part0 r1454Part1
private theorem r1454S1536N1172 : Budget r1454Packed 1454 r1454Den 1536 1172 2454 := @join r1454Packed 1454 r1454Den 1536 768 404 2428 26 r1454Part2 r1454Part3
private theorem r1454S0N2708 : Budget r1454Packed 1454 r1454Den 0 2708 2892 := @join r1454Packed 1454 r1454Den 0 1536 1172 438 2454 r1454S0N1536 r1454S1536N1172
theorem r1454 : (∑ j : Row, |coeff 1454 j|) ≤ 8/10^11 :=
  close_row 1454 (p:=r1454Packed) (d:=r1454Den) (b:=2892) r1454Bits r1454Scale (by decide) r1454S0N2708
#print axioms r1454
end HopfSpec.MixedReport.FrozenRows.RowBatch
