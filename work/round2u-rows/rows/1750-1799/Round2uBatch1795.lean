import Round2uBatch1795P0
import Round2uBatch1795P1
import Round2uBatch1795P2
import Round2uBatch1795P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1795S0N1536 : Budget r1795Packed 1795 r1795Den 0 1536 96 := @join r1795Packed 1795 r1795Den 0 768 768 48 48 r1795Part0 r1795Part1
private theorem r1795S1536N1172 : Budget r1795Packed 1795 r1795Den 1536 1172 541 := @join r1795Packed 1795 r1795Den 1536 768 404 516 25 r1795Part2 r1795Part3
private theorem r1795S0N2708 : Budget r1795Packed 1795 r1795Den 0 2708 637 := @join r1795Packed 1795 r1795Den 0 1536 1172 96 541 r1795S0N1536 r1795S1536N1172
theorem r1795 : (∑ j : Row, |coeff 1795 j|) ≤ 8/10^11 :=
  close_row 1795 (p:=r1795Packed) (d:=r1795Den) (b:=637) r1795Bits r1795Scale (by decide) r1795S0N2708
#print axioms r1795
end HopfSpec.MixedReport.FrozenRows.RowBatch
