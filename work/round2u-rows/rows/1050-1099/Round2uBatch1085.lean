import Round2uBatch1085P0
import Round2uBatch1085P1
import Round2uBatch1085P2
import Round2uBatch1085P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1085S0N1536 : Budget r1085Packed 1085 r1085Den 0 1536 948 := @join r1085Packed 1085 r1085Den 0 768 768 48 900 r1085Part0 r1085Part1
private theorem r1085S1536N1172 : Budget r1085Packed 1085 r1085Den 1536 1172 1436 := @join r1085Packed 1085 r1085Den 1536 768 404 1411 25 r1085Part2 r1085Part3
private theorem r1085S0N2708 : Budget r1085Packed 1085 r1085Den 0 2708 2384 := @join r1085Packed 1085 r1085Den 0 1536 1172 948 1436 r1085S0N1536 r1085S1536N1172
theorem r1085 : (∑ j : Row, |coeff 1085 j|) ≤ 8/10^11 :=
  close_row 1085 (p:=r1085Packed) (d:=r1085Den) (b:=2384) r1085Bits r1085Scale (by decide) r1085S0N2708
#print axioms r1085
end HopfSpec.MixedReport.FrozenRows.RowBatch
