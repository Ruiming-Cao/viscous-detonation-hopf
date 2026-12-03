import Round2uBatch0622P0
import Round2uBatch0622P1
import Round2uBatch0622P2
import Round2uBatch0622P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0622S0N1536 : Budget r0622Packed 622 r0622Den 0 1536 2767 := @join r0622Packed 622 r0622Den 0 768 768 510 2257 r0622Part0 r0622Part1
private theorem r0622S1536N1172 : Budget r0622Packed 622 r0622Den 1536 1172 2493 := @join r0622Packed 622 r0622Den 1536 768 404 2467 26 r0622Part2 r0622Part3
private theorem r0622S0N2708 : Budget r0622Packed 622 r0622Den 0 2708 5260 := @join r0622Packed 622 r0622Den 0 1536 1172 2767 2493 r0622S0N1536 r0622S1536N1172
theorem r0622 : (∑ j : Row, |coeff 622 j|) ≤ 8/10^11 :=
  close_row 622 (p:=r0622Packed) (d:=r0622Den) (b:=5260) r0622Bits r0622Scale (by decide) r0622S0N2708
#print axioms r0622
end HopfSpec.MixedReport.FrozenRows.RowBatch
