import Round2uBatch0133P0
import Round2uBatch0133P1
import Round2uBatch0133P2
import Round2uBatch0133P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0133S0N1536 : Budget r0133Packed 133 r0133Den 0 1536 2316 := @join r0133Packed 133 r0133Den 0 768 768 1068 1248 r0133Part0 r0133Part1
private theorem r0133S1536N1172 : Budget r0133Packed 133 r0133Den 1536 1172 1401 := @join r0133Packed 133 r0133Den 1536 768 404 1376 25 r0133Part2 r0133Part3
private theorem r0133S0N2708 : Budget r0133Packed 133 r0133Den 0 2708 3717 := @join r0133Packed 133 r0133Den 0 1536 1172 2316 1401 r0133S0N1536 r0133S1536N1172
theorem r0133 : (∑ j : Row, |coeff 133 j|) ≤ 8/10^11 :=
  close_row 133 (p:=r0133Packed) (d:=r0133Den) (b:=3717) r0133Bits r0133Scale (by decide) r0133S0N2708
#print axioms r0133
end HopfSpec.MixedReport.FrozenRows.RowBatch
