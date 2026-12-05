import Round2uBatch1007P0
import Round2uBatch1007P1
import Round2uBatch1007P2
import Round2uBatch1007P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1007S0N1536 : Budget r1007Packed 1007 r1007Den 0 1536 611 := @join r1007Packed 1007 r1007Den 0 768 768 48 563 r1007Part0 r1007Part1
private theorem r1007S1536N1172 : Budget r1007Packed 1007 r1007Den 1536 1172 810 := @join r1007Packed 1007 r1007Den 1536 768 404 785 25 r1007Part2 r1007Part3
private theorem r1007S0N2708 : Budget r1007Packed 1007 r1007Den 0 2708 1421 := @join r1007Packed 1007 r1007Den 0 1536 1172 611 810 r1007S0N1536 r1007S1536N1172
theorem r1007 : (∑ j : Row, |coeff 1007 j|) ≤ 8/10^11 :=
  close_row 1007 (p:=r1007Packed) (d:=r1007Den) (b:=1421) r1007Bits r1007Scale (by decide) r1007S0N2708
#print axioms r1007
end HopfSpec.MixedReport.FrozenRows.RowBatch
