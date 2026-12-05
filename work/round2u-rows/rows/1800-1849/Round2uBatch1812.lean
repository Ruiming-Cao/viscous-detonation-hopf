import Round2uBatch1812P0
import Round2uBatch1812P1
import Round2uBatch1812P2
import Round2uBatch1812P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1812S0N1536 : Budget r1812Packed 1812 r1812Den 0 1536 96 := @join r1812Packed 1812 r1812Den 0 768 768 48 48 r1812Part0 r1812Part1
private theorem r1812S1536N1172 : Budget r1812Packed 1812 r1812Den 1536 1172 351 := @join r1812Packed 1812 r1812Den 1536 768 404 326 25 r1812Part2 r1812Part3
private theorem r1812S0N2708 : Budget r1812Packed 1812 r1812Den 0 2708 447 := @join r1812Packed 1812 r1812Den 0 1536 1172 96 351 r1812S0N1536 r1812S1536N1172
theorem r1812 : (∑ j : Row, |coeff 1812 j|) ≤ 8/10^11 :=
  close_row 1812 (p:=r1812Packed) (d:=r1812Den) (b:=447) r1812Bits r1812Scale (by decide) r1812S0N2708
#print axioms r1812
end HopfSpec.MixedReport.FrozenRows.RowBatch
