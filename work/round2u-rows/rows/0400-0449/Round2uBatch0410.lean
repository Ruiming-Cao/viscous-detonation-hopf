import Round2uBatch0410P0
import Round2uBatch0410P1
import Round2uBatch0410P2
import Round2uBatch0410P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0410S0N1536 : Budget r0410Packed 410 r0410Den 0 1536 3421 := @join r0410Packed 410 r0410Den 0 768 768 1121 2300 r0410Part0 r0410Part1
private theorem r0410S1536N1172 : Budget r0410Packed 410 r0410Den 1536 1172 2382 := @join r0410Packed 410 r0410Den 1536 768 404 2356 26 r0410Part2 r0410Part3
private theorem r0410S0N2708 : Budget r0410Packed 410 r0410Den 0 2708 5803 := @join r0410Packed 410 r0410Den 0 1536 1172 3421 2382 r0410S0N1536 r0410S1536N1172
theorem r0410 : (∑ j : Row, |coeff 410 j|) ≤ 8/10^11 :=
  close_row 410 (p:=r0410Packed) (d:=r0410Den) (b:=5803) r0410Bits r0410Scale (by decide) r0410S0N2708
#print axioms r0410
end HopfSpec.MixedReport.FrozenRows.RowBatch
