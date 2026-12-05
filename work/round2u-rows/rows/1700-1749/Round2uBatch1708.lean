import Round2uBatch1708P0
import Round2uBatch1708P1
import Round2uBatch1708P2
import Round2uBatch1708P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1708S0N1536 : Budget r1708Packed 1708 r1708Den 0 1536 96 := @join r1708Packed 1708 r1708Den 0 768 768 48 48 r1708Part0 r1708Part1
private theorem r1708S1536N1172 : Budget r1708Packed 1708 r1708Den 1536 1172 478 := @join r1708Packed 1708 r1708Den 1536 768 404 453 25 r1708Part2 r1708Part3
private theorem r1708S0N2708 : Budget r1708Packed 1708 r1708Den 0 2708 574 := @join r1708Packed 1708 r1708Den 0 1536 1172 96 478 r1708S0N1536 r1708S1536N1172
theorem r1708 : (∑ j : Row, |coeff 1708 j|) ≤ 8/10^11 :=
  close_row 1708 (p:=r1708Packed) (d:=r1708Den) (b:=574) r1708Bits r1708Scale (by decide) r1708S0N2708
#print axioms r1708
end HopfSpec.MixedReport.FrozenRows.RowBatch
