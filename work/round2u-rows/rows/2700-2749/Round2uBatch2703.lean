import Round2uBatch2703P0
import Round2uBatch2703P1
import Round2uBatch2703P2
import Round2uBatch2703P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2703S0N1536 : Budget r2703Packed 2703 r2703Den 0 1536 96 := @join r2703Packed 2703 r2703Den 0 768 768 48 48 r2703Part0 r2703Part1
private theorem r2703S1536N1172 : Budget r2703Packed 2703 r2703Den 1536 1172 73 := @join r2703Packed 2703 r2703Den 1536 768 404 48 25 r2703Part2 r2703Part3
private theorem r2703S0N2708 : Budget r2703Packed 2703 r2703Den 0 2708 169 := @join r2703Packed 2703 r2703Den 0 1536 1172 96 73 r2703S0N1536 r2703S1536N1172
theorem r2703 : (∑ j : Row, |coeff 2703 j|) ≤ 8/10^11 :=
  close_row 2703 (p:=r2703Packed) (d:=r2703Den) (b:=169) r2703Bits r2703Scale (by decide) r2703S0N2708
#print axioms r2703
end HopfSpec.MixedReport.FrozenRows.RowBatch
