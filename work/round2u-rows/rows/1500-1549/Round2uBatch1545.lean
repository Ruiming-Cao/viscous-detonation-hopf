import Round2uBatch1545P0
import Round2uBatch1545P1
import Round2uBatch1545P2
import Round2uBatch1545P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1545S0N1536 : Budget r1545Packed 1545 r1545Den 0 1536 99 := @join r1545Packed 1545 r1545Den 0 768 768 48 51 r1545Part0 r1545Part1
private theorem r1545S1536N1172 : Budget r1545Packed 1545 r1545Den 1536 1172 1535 := @join r1545Packed 1545 r1545Den 1536 768 404 1510 25 r1545Part2 r1545Part3
private theorem r1545S0N2708 : Budget r1545Packed 1545 r1545Den 0 2708 1634 := @join r1545Packed 1545 r1545Den 0 1536 1172 99 1535 r1545S0N1536 r1545S1536N1172
theorem r1545 : (∑ j : Row, |coeff 1545 j|) ≤ 8/10^11 :=
  close_row 1545 (p:=r1545Packed) (d:=r1545Den) (b:=1634) r1545Bits r1545Scale (by decide) r1545S0N2708
#print axioms r1545
end HopfSpec.MixedReport.FrozenRows.RowBatch
