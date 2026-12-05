import Round2uBatch1653P0
import Round2uBatch1653P1
import Round2uBatch1653P2
import Round2uBatch1653P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1653S0N1536 : Budget r1653Packed 1653 r1653Den 0 1536 96 := @join r1653Packed 1653 r1653Den 0 768 768 48 48 r1653Part0 r1653Part1
private theorem r1653S1536N1172 : Budget r1653Packed 1653 r1653Den 1536 1172 1137 := @join r1653Packed 1653 r1653Den 1536 768 404 1112 25 r1653Part2 r1653Part3
private theorem r1653S0N2708 : Budget r1653Packed 1653 r1653Den 0 2708 1233 := @join r1653Packed 1653 r1653Den 0 1536 1172 96 1137 r1653S0N1536 r1653S1536N1172
theorem r1653 : (∑ j : Row, |coeff 1653 j|) ≤ 8/10^11 :=
  close_row 1653 (p:=r1653Packed) (d:=r1653Den) (b:=1233) r1653Bits r1653Scale (by decide) r1653S0N2708
#print axioms r1653
end HopfSpec.MixedReport.FrozenRows.RowBatch
