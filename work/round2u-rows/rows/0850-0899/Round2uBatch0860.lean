import Round2uBatch0860P0
import Round2uBatch0860P1
import Round2uBatch0860P2
import Round2uBatch0860P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0860S0N1536 : Budget r0860Packed 860 r0860Den 0 1536 595 := @join r0860Packed 860 r0860Den 0 768 768 48 547 r0860Part0 r0860Part1
private theorem r0860S1536N1172 : Budget r0860Packed 860 r0860Den 1536 1172 591 := @join r0860Packed 860 r0860Den 1536 768 404 566 25 r0860Part2 r0860Part3
private theorem r0860S0N2708 : Budget r0860Packed 860 r0860Den 0 2708 1186 := @join r0860Packed 860 r0860Den 0 1536 1172 595 591 r0860S0N1536 r0860S1536N1172
theorem r0860 : (∑ j : Row, |coeff 860 j|) ≤ 8/10^11 :=
  close_row 860 (p:=r0860Packed) (d:=r0860Den) (b:=1186) r0860Bits r0860Scale (by decide) r0860S0N2708
#print axioms r0860
end HopfSpec.MixedReport.FrozenRows.RowBatch
