import Round2uBatch1419P0
import Round2uBatch1419P1
import Round2uBatch1419P2
import Round2uBatch1419P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1419S0N1536 : Budget r1419Packed 1419 r1419Den 0 1536 229 := @join r1419Packed 1419 r1419Den 0 768 768 48 181 r1419Part0 r1419Part1
private theorem r1419S1536N1172 : Budget r1419Packed 1419 r1419Den 1536 1172 781 := @join r1419Packed 1419 r1419Den 1536 768 404 756 25 r1419Part2 r1419Part3
private theorem r1419S0N2708 : Budget r1419Packed 1419 r1419Den 0 2708 1010 := @join r1419Packed 1419 r1419Den 0 1536 1172 229 781 r1419S0N1536 r1419S1536N1172
theorem r1419 : (∑ j : Row, |coeff 1419 j|) ≤ 8/10^11 :=
  close_row 1419 (p:=r1419Packed) (d:=r1419Den) (b:=1010) r1419Bits r1419Scale (by decide) r1419S0N2708
#print axioms r1419
end HopfSpec.MixedReport.FrozenRows.RowBatch
