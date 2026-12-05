import Round2uBatch1447P0
import Round2uBatch1447P1
import Round2uBatch1447P2
import Round2uBatch1447P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1447S0N1536 : Budget r1447Packed 1447 r1447Den 0 1536 199 := @join r1447Packed 1447 r1447Den 0 768 768 48 151 r1447Part0 r1447Part1
private theorem r1447S1536N1172 : Budget r1447Packed 1447 r1447Den 1536 1172 752 := @join r1447Packed 1447 r1447Den 1536 768 404 727 25 r1447Part2 r1447Part3
private theorem r1447S0N2708 : Budget r1447Packed 1447 r1447Den 0 2708 951 := @join r1447Packed 1447 r1447Den 0 1536 1172 199 752 r1447S0N1536 r1447S1536N1172
theorem r1447 : (∑ j : Row, |coeff 1447 j|) ≤ 8/10^11 :=
  close_row 1447 (p:=r1447Packed) (d:=r1447Den) (b:=951) r1447Bits r1447Scale (by decide) r1447S0N2708
#print axioms r1447
end HopfSpec.MixedReport.FrozenRows.RowBatch
