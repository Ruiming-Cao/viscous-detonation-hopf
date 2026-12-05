import Round2uBatch0854P0
import Round2uBatch0854P1
import Round2uBatch0854P2
import Round2uBatch0854P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0854S0N1536 : Budget r0854Packed 854 r0854Den 0 1536 2125 := @join r0854Packed 854 r0854Den 0 768 768 48 2077 r0854Part0 r0854Part1
private theorem r0854S1536N1172 : Budget r0854Packed 854 r0854Den 1536 1172 2378 := @join r0854Packed 854 r0854Den 1536 768 404 2353 25 r0854Part2 r0854Part3
private theorem r0854S0N2708 : Budget r0854Packed 854 r0854Den 0 2708 4503 := @join r0854Packed 854 r0854Den 0 1536 1172 2125 2378 r0854S0N1536 r0854S1536N1172
theorem r0854 : (∑ j : Row, |coeff 854 j|) ≤ 8/10^11 :=
  close_row 854 (p:=r0854Packed) (d:=r0854Den) (b:=4503) r0854Bits r0854Scale (by decide) r0854S0N2708
#print axioms r0854
end HopfSpec.MixedReport.FrozenRows.RowBatch
