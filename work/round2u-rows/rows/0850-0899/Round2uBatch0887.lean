import Round2uBatch0887P0
import Round2uBatch0887P1
import Round2uBatch0887P2
import Round2uBatch0887P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0887S0N1536 : Budget r0887Packed 887 r0887Den 0 1536 800 := @join r0887Packed 887 r0887Den 0 768 768 48 752 r0887Part0 r0887Part1
private theorem r0887S1536N1172 : Budget r0887Packed 887 r0887Den 1536 1172 759 := @join r0887Packed 887 r0887Den 1536 768 404 734 25 r0887Part2 r0887Part3
private theorem r0887S0N2708 : Budget r0887Packed 887 r0887Den 0 2708 1559 := @join r0887Packed 887 r0887Den 0 1536 1172 800 759 r0887S0N1536 r0887S1536N1172
theorem r0887 : (∑ j : Row, |coeff 887 j|) ≤ 8/10^11 :=
  close_row 887 (p:=r0887Packed) (d:=r0887Den) (b:=1559) r0887Bits r0887Scale (by decide) r0887S0N2708
#print axioms r0887
end HopfSpec.MixedReport.FrozenRows.RowBatch
