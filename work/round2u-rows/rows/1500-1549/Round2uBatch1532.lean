import Round2uBatch1532P0
import Round2uBatch1532P1
import Round2uBatch1532P2
import Round2uBatch1532P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1532S0N1536 : Budget r1532Packed 1532 r1532Den 0 1536 104 := @join r1532Packed 1532 r1532Den 0 768 768 48 56 r1532Part0 r1532Part1
private theorem r1532S1536N1172 : Budget r1532Packed 1532 r1532Den 1536 1172 577 := @join r1532Packed 1532 r1532Den 1536 768 404 552 25 r1532Part2 r1532Part3
private theorem r1532S0N2708 : Budget r1532Packed 1532 r1532Den 0 2708 681 := @join r1532Packed 1532 r1532Den 0 1536 1172 104 577 r1532S0N1536 r1532S1536N1172
theorem r1532 : (∑ j : Row, |coeff 1532 j|) ≤ 8/10^11 :=
  close_row 1532 (p:=r1532Packed) (d:=r1532Den) (b:=681) r1532Bits r1532Scale (by decide) r1532S0N2708
#print axioms r1532
end HopfSpec.MixedReport.FrozenRows.RowBatch
