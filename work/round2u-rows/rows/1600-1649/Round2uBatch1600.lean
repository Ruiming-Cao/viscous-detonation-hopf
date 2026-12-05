import Round2uBatch1600P0
import Round2uBatch1600P1
import Round2uBatch1600P2
import Round2uBatch1600P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1600S0N1536 : Budget r1600Packed 1600 r1600Den 0 1536 96 := @join r1600Packed 1600 r1600Den 0 768 768 48 48 r1600Part0 r1600Part1
private theorem r1600S1536N1172 : Budget r1600Packed 1600 r1600Den 1536 1172 552 := @join r1600Packed 1600 r1600Den 1536 768 404 527 25 r1600Part2 r1600Part3
private theorem r1600S0N2708 : Budget r1600Packed 1600 r1600Den 0 2708 648 := @join r1600Packed 1600 r1600Den 0 1536 1172 96 552 r1600S0N1536 r1600S1536N1172
theorem r1600 : (∑ j : Row, |coeff 1600 j|) ≤ 8/10^11 :=
  close_row 1600 (p:=r1600Packed) (d:=r1600Den) (b:=648) r1600Bits r1600Scale (by decide) r1600S0N2708
#print axioms r1600
end HopfSpec.MixedReport.FrozenRows.RowBatch
