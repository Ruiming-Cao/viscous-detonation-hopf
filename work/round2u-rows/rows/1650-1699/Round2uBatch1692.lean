import Round2uBatch1692P0
import Round2uBatch1692P1
import Round2uBatch1692P2
import Round2uBatch1692P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1692S0N1536 : Budget r1692Packed 1692 r1692Den 0 1536 96 := @join r1692Packed 1692 r1692Den 0 768 768 48 48 r1692Part0 r1692Part1
private theorem r1692S1536N1172 : Budget r1692Packed 1692 r1692Den 1536 1172 478 := @join r1692Packed 1692 r1692Den 1536 768 404 453 25 r1692Part2 r1692Part3
private theorem r1692S0N2708 : Budget r1692Packed 1692 r1692Den 0 2708 574 := @join r1692Packed 1692 r1692Den 0 1536 1172 96 478 r1692S0N1536 r1692S1536N1172
theorem r1692 : (∑ j : Row, |coeff 1692 j|) ≤ 8/10^11 :=
  close_row 1692 (p:=r1692Packed) (d:=r1692Den) (b:=574) r1692Bits r1692Scale (by decide) r1692S0N2708
#print axioms r1692
end HopfSpec.MixedReport.FrozenRows.RowBatch
