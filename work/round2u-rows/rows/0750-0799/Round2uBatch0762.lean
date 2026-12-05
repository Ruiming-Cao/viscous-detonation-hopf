import Round2uBatch0762P0
import Round2uBatch0762P1
import Round2uBatch0762P2
import Round2uBatch0762P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0762S0N1536 : Budget r0762Packed 762 r0762Den 0 1536 2513 := @join r0762Packed 762 r0762Den 0 768 768 115 2398 r0762Part0 r0762Part1
private theorem r0762S1536N1172 : Budget r0762Packed 762 r0762Den 1536 1172 2460 := @join r0762Packed 762 r0762Den 1536 768 404 2434 26 r0762Part2 r0762Part3
private theorem r0762S0N2708 : Budget r0762Packed 762 r0762Den 0 2708 4973 := @join r0762Packed 762 r0762Den 0 1536 1172 2513 2460 r0762S0N1536 r0762S1536N1172
theorem r0762 : (∑ j : Row, |coeff 762 j|) ≤ 8/10^11 :=
  close_row 762 (p:=r0762Packed) (d:=r0762Den) (b:=4973) r0762Bits r0762Scale (by decide) r0762S0N2708
#print axioms r0762
end HopfSpec.MixedReport.FrozenRows.RowBatch
