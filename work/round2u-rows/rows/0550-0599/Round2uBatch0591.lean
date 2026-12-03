import Round2uBatch0591P0
import Round2uBatch0591P1
import Round2uBatch0591P2
import Round2uBatch0591P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0591S0N1536 : Budget r0591Packed 591 r0591Den 0 1536 1024 := @join r0591Packed 591 r0591Den 0 768 768 241 783 r0591Part0 r0591Part1
private theorem r0591S1536N1172 : Budget r0591Packed 591 r0591Den 1536 1172 761 := @join r0591Packed 591 r0591Den 1536 768 404 736 25 r0591Part2 r0591Part3
private theorem r0591S0N2708 : Budget r0591Packed 591 r0591Den 0 2708 1785 := @join r0591Packed 591 r0591Den 0 1536 1172 1024 761 r0591S0N1536 r0591S1536N1172
theorem r0591 : (∑ j : Row, |coeff 591 j|) ≤ 8/10^11 :=
  close_row 591 (p:=r0591Packed) (d:=r0591Den) (b:=1785) r0591Bits r0591Scale (by decide) r0591S0N2708
#print axioms r0591
end HopfSpec.MixedReport.FrozenRows.RowBatch
