import Round2uBatch1996P0
import Round2uBatch1996P1
import Round2uBatch1996P2
import Round2uBatch1996P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1996S0N1536 : Budget r1996Packed 1996 r1996Den 0 1536 96 := @join r1996Packed 1996 r1996Den 0 768 768 48 48 r1996Part0 r1996Part1
private theorem r1996S1536N1172 : Budget r1996Packed 1996 r1996Den 1536 1172 234 := @join r1996Packed 1996 r1996Den 1536 768 404 209 25 r1996Part2 r1996Part3
private theorem r1996S0N2708 : Budget r1996Packed 1996 r1996Den 0 2708 330 := @join r1996Packed 1996 r1996Den 0 1536 1172 96 234 r1996S0N1536 r1996S1536N1172
theorem r1996 : (∑ j : Row, |coeff 1996 j|) ≤ 8/10^11 :=
  close_row 1996 (p:=r1996Packed) (d:=r1996Den) (b:=330) r1996Bits r1996Scale (by decide) r1996S0N2708
#print axioms r1996
end HopfSpec.MixedReport.FrozenRows.RowBatch
