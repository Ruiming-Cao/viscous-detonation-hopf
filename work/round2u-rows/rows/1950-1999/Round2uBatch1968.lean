import Round2uBatch1968P0
import Round2uBatch1968P1
import Round2uBatch1968P2
import Round2uBatch1968P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1968S0N1536 : Budget r1968Packed 1968 r1968Den 0 1536 96 := @join r1968Packed 1968 r1968Den 0 768 768 48 48 r1968Part0 r1968Part1
private theorem r1968S1536N1172 : Budget r1968Packed 1968 r1968Den 1536 1172 279 := @join r1968Packed 1968 r1968Den 1536 768 404 254 25 r1968Part2 r1968Part3
private theorem r1968S0N2708 : Budget r1968Packed 1968 r1968Den 0 2708 375 := @join r1968Packed 1968 r1968Den 0 1536 1172 96 279 r1968S0N1536 r1968S1536N1172
theorem r1968 : (∑ j : Row, |coeff 1968 j|) ≤ 8/10^11 :=
  close_row 1968 (p:=r1968Packed) (d:=r1968Den) (b:=375) r1968Bits r1968Scale (by decide) r1968S0N2708
#print axioms r1968
end HopfSpec.MixedReport.FrozenRows.RowBatch
