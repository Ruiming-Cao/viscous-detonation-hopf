import Round2uBatch0528P0
import Round2uBatch0528P1
import Round2uBatch0528P2
import Round2uBatch0528P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0528S0N1536 : Budget r0528Packed 528 r0528Den 0 1536 777 := @join r0528Packed 528 r0528Den 0 768 768 209 568 r0528Part0 r0528Part1
private theorem r0528S1536N1172 : Budget r0528Packed 528 r0528Den 1536 1172 595 := @join r0528Packed 528 r0528Den 1536 768 404 570 25 r0528Part2 r0528Part3
private theorem r0528S0N2708 : Budget r0528Packed 528 r0528Den 0 2708 1372 := @join r0528Packed 528 r0528Den 0 1536 1172 777 595 r0528S0N1536 r0528S1536N1172
theorem r0528 : (∑ j : Row, |coeff 528 j|) ≤ 8/10^11 :=
  close_row 528 (p:=r0528Packed) (d:=r0528Den) (b:=1372) r0528Bits r0528Scale (by decide) r0528S0N2708
#print axioms r0528
end HopfSpec.MixedReport.FrozenRows.RowBatch
