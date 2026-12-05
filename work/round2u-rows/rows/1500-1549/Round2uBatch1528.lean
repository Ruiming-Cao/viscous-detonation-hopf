import Round2uBatch1528P0
import Round2uBatch1528P1
import Round2uBatch1528P2
import Round2uBatch1528P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1528S0N1536 : Budget r1528Packed 1528 r1528Den 0 1536 109 := @join r1528Packed 1528 r1528Den 0 768 768 48 61 r1528Part0 r1528Part1
private theorem r1528S1536N1172 : Budget r1528Packed 1528 r1528Den 1536 1172 634 := @join r1528Packed 1528 r1528Den 1536 768 404 609 25 r1528Part2 r1528Part3
private theorem r1528S0N2708 : Budget r1528Packed 1528 r1528Den 0 2708 743 := @join r1528Packed 1528 r1528Den 0 1536 1172 109 634 r1528S0N1536 r1528S1536N1172
theorem r1528 : (∑ j : Row, |coeff 1528 j|) ≤ 8/10^11 :=
  close_row 1528 (p:=r1528Packed) (d:=r1528Den) (b:=743) r1528Bits r1528Scale (by decide) r1528S0N2708
#print axioms r1528
end HopfSpec.MixedReport.FrozenRows.RowBatch
