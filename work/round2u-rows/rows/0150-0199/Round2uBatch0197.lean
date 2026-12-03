import Round2uBatch0197P0
import Round2uBatch0197P1
import Round2uBatch0197P2
import Round2uBatch0197P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0197S0N1536 : Budget r0197Packed 197 r0197Den 0 1536 2314 := @join r0197Packed 197 r0197Den 0 768 768 964 1350 r0197Part0 r0197Part1
private theorem r0197S1536N1172 : Budget r0197Packed 197 r0197Den 1536 1172 1341 := @join r0197Packed 197 r0197Den 1536 768 404 1316 25 r0197Part2 r0197Part3
private theorem r0197S0N2708 : Budget r0197Packed 197 r0197Den 0 2708 3655 := @join r0197Packed 197 r0197Den 0 1536 1172 2314 1341 r0197S0N1536 r0197S1536N1172
theorem r0197 : (∑ j : Row, |coeff 197 j|) ≤ 8/10^11 :=
  close_row 197 (p:=r0197Packed) (d:=r0197Den) (b:=3655) r0197Bits r0197Scale (by decide) r0197S0N2708
#print axioms r0197
end HopfSpec.MixedReport.FrozenRows.RowBatch
