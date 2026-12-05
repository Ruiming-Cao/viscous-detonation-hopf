import Round2uBatch0952P0
import Round2uBatch0952P1
import Round2uBatch0952P2
import Round2uBatch0952P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0952S0N1536 : Budget r0952Packed 952 r0952Den 0 1536 501 := @join r0952Packed 952 r0952Den 0 768 768 48 453 r0952Part0 r0952Part1
private theorem r0952S1536N1172 : Budget r0952Packed 952 r0952Den 1536 1172 559 := @join r0952Packed 952 r0952Den 1536 768 404 534 25 r0952Part2 r0952Part3
private theorem r0952S0N2708 : Budget r0952Packed 952 r0952Den 0 2708 1060 := @join r0952Packed 952 r0952Den 0 1536 1172 501 559 r0952S0N1536 r0952S1536N1172
theorem r0952 : (∑ j : Row, |coeff 952 j|) ≤ 8/10^11 :=
  close_row 952 (p:=r0952Packed) (d:=r0952Den) (b:=1060) r0952Bits r0952Scale (by decide) r0952S0N2708
#print axioms r0952
end HopfSpec.MixedReport.FrozenRows.RowBatch
