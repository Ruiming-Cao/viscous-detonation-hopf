import Round2uBatch1320P0
import Round2uBatch1320P1
import Round2uBatch1320P2
import Round2uBatch1320P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1320S0N1536 : Budget r1320Packed 1320 r1320Den 0 1536 267 := @join r1320Packed 1320 r1320Den 0 768 768 48 219 r1320Part0 r1320Part1
private theorem r1320S1536N1172 : Budget r1320Packed 1320 r1320Den 1536 1172 619 := @join r1320Packed 1320 r1320Den 1536 768 404 594 25 r1320Part2 r1320Part3
private theorem r1320S0N2708 : Budget r1320Packed 1320 r1320Den 0 2708 886 := @join r1320Packed 1320 r1320Den 0 1536 1172 267 619 r1320S0N1536 r1320S1536N1172
theorem r1320 : (∑ j : Row, |coeff 1320 j|) ≤ 8/10^11 :=
  close_row 1320 (p:=r1320Packed) (d:=r1320Den) (b:=886) r1320Bits r1320Scale (by decide) r1320S0N2708
#print axioms r1320
end HopfSpec.MixedReport.FrozenRows.RowBatch
