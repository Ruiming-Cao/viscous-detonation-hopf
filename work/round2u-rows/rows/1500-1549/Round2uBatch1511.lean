import Round2uBatch1511P0
import Round2uBatch1511P1
import Round2uBatch1511P2
import Round2uBatch1511P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1511S0N1536 : Budget r1511Packed 1511 r1511Den 0 1536 158 := @join r1511Packed 1511 r1511Den 0 768 768 48 110 r1511Part0 r1511Part1
private theorem r1511S1536N1172 : Budget r1511Packed 1511 r1511Den 1536 1172 764 := @join r1511Packed 1511 r1511Den 1536 768 404 739 25 r1511Part2 r1511Part3
private theorem r1511S0N2708 : Budget r1511Packed 1511 r1511Den 0 2708 922 := @join r1511Packed 1511 r1511Den 0 1536 1172 158 764 r1511S0N1536 r1511S1536N1172
theorem r1511 : (∑ j : Row, |coeff 1511 j|) ≤ 8/10^11 :=
  close_row 1511 (p:=r1511Packed) (d:=r1511Den) (b:=922) r1511Bits r1511Scale (by decide) r1511S0N2708
#print axioms r1511
end HopfSpec.MixedReport.FrozenRows.RowBatch
