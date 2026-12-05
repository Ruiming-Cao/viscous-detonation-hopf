import Round2uBatch1395P0
import Round2uBatch1395P1
import Round2uBatch1395P2
import Round2uBatch1395P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1395S0N1536 : Budget r1395Packed 1395 r1395Den 0 1536 289 := @join r1395Packed 1395 r1395Den 0 768 768 48 241 r1395Part0 r1395Part1
private theorem r1395S1536N1172 : Budget r1395Packed 1395 r1395Den 1536 1172 788 := @join r1395Packed 1395 r1395Den 1536 768 404 763 25 r1395Part2 r1395Part3
private theorem r1395S0N2708 : Budget r1395Packed 1395 r1395Den 0 2708 1077 := @join r1395Packed 1395 r1395Den 0 1536 1172 289 788 r1395S0N1536 r1395S1536N1172
theorem r1395 : (∑ j : Row, |coeff 1395 j|) ≤ 8/10^11 :=
  close_row 1395 (p:=r1395Packed) (d:=r1395Den) (b:=1077) r1395Bits r1395Scale (by decide) r1395S0N2708
#print axioms r1395
end HopfSpec.MixedReport.FrozenRows.RowBatch
