import Round2uBatch1613P0
import Round2uBatch1613P1
import Round2uBatch1613P2
import Round2uBatch1613P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1613S0N1536 : Budget r1613Packed 1613 r1613Den 0 1536 96 := @join r1613Packed 1613 r1613Den 0 768 768 48 48 r1613Part0 r1613Part1
private theorem r1613S1536N1172 : Budget r1613Packed 1613 r1613Den 1536 1172 1234 := @join r1613Packed 1613 r1613Den 1536 768 404 1209 25 r1613Part2 r1613Part3
private theorem r1613S0N2708 : Budget r1613Packed 1613 r1613Den 0 2708 1330 := @join r1613Packed 1613 r1613Den 0 1536 1172 96 1234 r1613S0N1536 r1613S1536N1172
theorem r1613 : (∑ j : Row, |coeff 1613 j|) ≤ 8/10^11 :=
  close_row 1613 (p:=r1613Packed) (d:=r1613Den) (b:=1330) r1613Bits r1613Scale (by decide) r1613S0N2708
#print axioms r1613
end HopfSpec.MixedReport.FrozenRows.RowBatch
