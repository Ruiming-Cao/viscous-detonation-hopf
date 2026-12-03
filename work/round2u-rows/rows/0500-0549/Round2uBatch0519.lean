import Round2uBatch0519P0
import Round2uBatch0519P1
import Round2uBatch0519P2
import Round2uBatch0519P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0519S0N1536 : Budget r0519Packed 519 r0519Den 0 1536 1092 := @join r0519Packed 519 r0519Den 0 768 768 313 779 r0519Part0 r0519Part1
private theorem r0519S1536N1172 : Budget r0519Packed 519 r0519Den 1536 1172 822 := @join r0519Packed 519 r0519Den 1536 768 404 797 25 r0519Part2 r0519Part3
private theorem r0519S0N2708 : Budget r0519Packed 519 r0519Den 0 2708 1914 := @join r0519Packed 519 r0519Den 0 1536 1172 1092 822 r0519S0N1536 r0519S1536N1172
theorem r0519 : (∑ j : Row, |coeff 519 j|) ≤ 8/10^11 :=
  close_row 519 (p:=r0519Packed) (d:=r0519Den) (b:=1914) r0519Bits r0519Scale (by decide) r0519S0N2708
#print axioms r0519
end HopfSpec.MixedReport.FrozenRows.RowBatch
