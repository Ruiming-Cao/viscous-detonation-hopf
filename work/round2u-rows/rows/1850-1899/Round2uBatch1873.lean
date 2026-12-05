import Round2uBatch1873P0
import Round2uBatch1873P1
import Round2uBatch1873P2
import Round2uBatch1873P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1873S0N1536 : Budget r1873Packed 1873 r1873Den 0 1536 96 := @join r1873Packed 1873 r1873Den 0 768 768 48 48 r1873Part0 r1873Part1
private theorem r1873S1536N1172 : Budget r1873Packed 1873 r1873Den 1536 1172 671 := @join r1873Packed 1873 r1873Den 1536 768 404 646 25 r1873Part2 r1873Part3
private theorem r1873S0N2708 : Budget r1873Packed 1873 r1873Den 0 2708 767 := @join r1873Packed 1873 r1873Den 0 1536 1172 96 671 r1873S0N1536 r1873S1536N1172
theorem r1873 : (∑ j : Row, |coeff 1873 j|) ≤ 8/10^11 :=
  close_row 1873 (p:=r1873Packed) (d:=r1873Den) (b:=767) r1873Bits r1873Scale (by decide) r1873S0N2708
#print axioms r1873
end HopfSpec.MixedReport.FrozenRows.RowBatch
