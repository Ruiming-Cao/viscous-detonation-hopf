import Round2uBatch1860P0
import Round2uBatch1860P1
import Round2uBatch1860P2
import Round2uBatch1860P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1860S0N1536 : Budget r1860Packed 1860 r1860Den 0 1536 96 := @join r1860Packed 1860 r1860Den 0 768 768 48 48 r1860Part0 r1860Part1
private theorem r1860S1536N1172 : Budget r1860Packed 1860 r1860Den 1536 1172 350 := @join r1860Packed 1860 r1860Den 1536 768 404 325 25 r1860Part2 r1860Part3
private theorem r1860S0N2708 : Budget r1860Packed 1860 r1860Den 0 2708 446 := @join r1860Packed 1860 r1860Den 0 1536 1172 96 350 r1860S0N1536 r1860S1536N1172
theorem r1860 : (∑ j : Row, |coeff 1860 j|) ≤ 8/10^11 :=
  close_row 1860 (p:=r1860Packed) (d:=r1860Den) (b:=446) r1860Bits r1860Scale (by decide) r1860S0N2708
#print axioms r1860
end HopfSpec.MixedReport.FrozenRows.RowBatch
