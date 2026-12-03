import Round2uBatch0257P0
import Round2uBatch0257P1
import Round2uBatch0257P2
import Round2uBatch0257P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0257S0N1536 : Budget r0257Packed 257 r0257Den 0 1536 2190 := @join r0257Packed 257 r0257Den 0 768 768 874 1316 r0257Part0 r0257Part1
private theorem r0257S1536N1172 : Budget r0257Packed 257 r0257Den 1536 1172 1423 := @join r0257Packed 257 r0257Den 1536 768 404 1397 26 r0257Part2 r0257Part3
private theorem r0257S0N2708 : Budget r0257Packed 257 r0257Den 0 2708 3613 := @join r0257Packed 257 r0257Den 0 1536 1172 2190 1423 r0257S0N1536 r0257S1536N1172
theorem r0257 : (∑ j : Row, |coeff 257 j|) ≤ 8/10^11 :=
  close_row 257 (p:=r0257Packed) (d:=r0257Den) (b:=3613) r0257Bits r0257Scale (by decide) r0257S0N2708
#print axioms r0257
end HopfSpec.MixedReport.FrozenRows.RowBatch
