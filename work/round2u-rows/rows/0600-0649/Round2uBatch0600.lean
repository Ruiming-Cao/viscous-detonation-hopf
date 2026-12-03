import Round2uBatch0600P0
import Round2uBatch0600P1
import Round2uBatch0600P2
import Round2uBatch0600P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0600S0N1536 : Budget r0600Packed 600 r0600Den 0 1536 730 := @join r0600Packed 600 r0600Den 0 768 768 163 567 r0600Part0 r0600Part1
private theorem r0600S1536N1172 : Budget r0600Packed 600 r0600Den 1536 1172 605 := @join r0600Packed 600 r0600Den 1536 768 404 580 25 r0600Part2 r0600Part3
private theorem r0600S0N2708 : Budget r0600Packed 600 r0600Den 0 2708 1335 := @join r0600Packed 600 r0600Den 0 1536 1172 730 605 r0600S0N1536 r0600S1536N1172
theorem r0600 : (∑ j : Row, |coeff 600 j|) ≤ 8/10^11 :=
  close_row 600 (p:=r0600Packed) (d:=r0600Den) (b:=1335) r0600Bits r0600Scale (by decide) r0600S0N2708
#print axioms r0600
end HopfSpec.MixedReport.FrozenRows.RowBatch
