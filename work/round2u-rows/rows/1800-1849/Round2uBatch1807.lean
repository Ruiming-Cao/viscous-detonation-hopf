import Round2uBatch1807P0
import Round2uBatch1807P1
import Round2uBatch1807P2
import Round2uBatch1807P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1807S0N1536 : Budget r1807Packed 1807 r1807Den 0 1536 96 := @join r1807Packed 1807 r1807Den 0 768 768 48 48 r1807Part0 r1807Part1
private theorem r1807S1536N1172 : Budget r1807Packed 1807 r1807Den 1536 1172 537 := @join r1807Packed 1807 r1807Den 1536 768 404 512 25 r1807Part2 r1807Part3
private theorem r1807S0N2708 : Budget r1807Packed 1807 r1807Den 0 2708 633 := @join r1807Packed 1807 r1807Den 0 1536 1172 96 537 r1807S0N1536 r1807S1536N1172
theorem r1807 : (∑ j : Row, |coeff 1807 j|) ≤ 8/10^11 :=
  close_row 1807 (p:=r1807Packed) (d:=r1807Den) (b:=633) r1807Bits r1807Scale (by decide) r1807S0N2708
#print axioms r1807
end HopfSpec.MixedReport.FrozenRows.RowBatch
