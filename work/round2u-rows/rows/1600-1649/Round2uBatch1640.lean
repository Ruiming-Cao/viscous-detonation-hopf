import Round2uBatch1640P0
import Round2uBatch1640P1
import Round2uBatch1640P2
import Round2uBatch1640P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1640S0N1536 : Budget r1640Packed 1640 r1640Den 0 1536 96 := @join r1640Packed 1640 r1640Den 0 768 768 48 48 r1640Part0 r1640Part1
private theorem r1640S1536N1172 : Budget r1640Packed 1640 r1640Den 1536 1172 509 := @join r1640Packed 1640 r1640Den 1536 768 404 484 25 r1640Part2 r1640Part3
private theorem r1640S0N2708 : Budget r1640Packed 1640 r1640Den 0 2708 605 := @join r1640Packed 1640 r1640Den 0 1536 1172 96 509 r1640S0N1536 r1640S1536N1172
theorem r1640 : (∑ j : Row, |coeff 1640 j|) ≤ 8/10^11 :=
  close_row 1640 (p:=r1640Packed) (d:=r1640Den) (b:=605) r1640Bits r1640Scale (by decide) r1640S0N2708
#print axioms r1640
end HopfSpec.MixedReport.FrozenRows.RowBatch
