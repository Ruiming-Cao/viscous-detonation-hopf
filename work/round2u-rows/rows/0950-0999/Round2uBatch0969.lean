import Round2uBatch0969P0
import Round2uBatch0969P1
import Round2uBatch0969P2
import Round2uBatch0969P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0969S0N1536 : Budget r0969Packed 969 r0969Den 0 1536 1085 := @join r0969Packed 969 r0969Den 0 768 768 48 1037 r0969Part0 r0969Part1
private theorem r0969S1536N1172 : Budget r0969Packed 969 r0969Den 1536 1172 1421 := @join r0969Packed 969 r0969Den 1536 768 404 1396 25 r0969Part2 r0969Part3
private theorem r0969S0N2708 : Budget r0969Packed 969 r0969Den 0 2708 2506 := @join r0969Packed 969 r0969Den 0 1536 1172 1085 1421 r0969S0N1536 r0969S1536N1172
theorem r0969 : (∑ j : Row, |coeff 969 j|) ≤ 8/10^11 :=
  close_row 969 (p:=r0969Packed) (d:=r0969Den) (b:=2506) r0969Bits r0969Scale (by decide) r0969S0N2708
#print axioms r0969
end HopfSpec.MixedReport.FrozenRows.RowBatch
