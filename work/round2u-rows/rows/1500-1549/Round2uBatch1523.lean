import Round2uBatch1523P0
import Round2uBatch1523P1
import Round2uBatch1523P2
import Round2uBatch1523P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1523S0N1536 : Budget r1523Packed 1523 r1523Den 0 1536 159 := @join r1523Packed 1523 r1523Den 0 768 768 48 111 r1523Part0 r1523Part1
private theorem r1523S1536N1172 : Budget r1523Packed 1523 r1523Den 1536 1172 795 := @join r1523Packed 1523 r1523Den 1536 768 404 770 25 r1523Part2 r1523Part3
private theorem r1523S0N2708 : Budget r1523Packed 1523 r1523Den 0 2708 954 := @join r1523Packed 1523 r1523Den 0 1536 1172 159 795 r1523S0N1536 r1523S1536N1172
theorem r1523 : (∑ j : Row, |coeff 1523 j|) ≤ 8/10^11 :=
  close_row 1523 (p:=r1523Packed) (d:=r1523Den) (b:=954) r1523Bits r1523Scale (by decide) r1523S0N2708
#print axioms r1523
end HopfSpec.MixedReport.FrozenRows.RowBatch
