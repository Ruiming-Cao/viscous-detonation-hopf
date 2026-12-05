import Round2uBatch1343P0
import Round2uBatch1343P1
import Round2uBatch1343P2
import Round2uBatch1343P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1343S0N1536 : Budget r1343Packed 1343 r1343Den 0 1536 305 := @join r1343Packed 1343 r1343Den 0 768 768 48 257 r1343Part0 r1343Part1
private theorem r1343S1536N1172 : Budget r1343Packed 1343 r1343Den 1536 1172 805 := @join r1343Packed 1343 r1343Den 1536 768 404 780 25 r1343Part2 r1343Part3
private theorem r1343S0N2708 : Budget r1343Packed 1343 r1343Den 0 2708 1110 := @join r1343Packed 1343 r1343Den 0 1536 1172 305 805 r1343S0N1536 r1343S1536N1172
theorem r1343 : (∑ j : Row, |coeff 1343 j|) ≤ 8/10^11 :=
  close_row 1343 (p:=r1343Packed) (d:=r1343Den) (b:=1110) r1343Bits r1343Scale (by decide) r1343S0N2708
#print axioms r1343
end HopfSpec.MixedReport.FrozenRows.RowBatch
