import Round2uBatch0588P0
import Round2uBatch0588P1
import Round2uBatch0588P2
import Round2uBatch0588P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0588S0N1536 : Budget r0588Packed 588 r0588Den 0 1536 756 := @join r0588Packed 588 r0588Den 0 768 768 167 589 r0588Part0 r0588Part1
private theorem r0588S1536N1172 : Budget r0588Packed 588 r0588Den 1536 1172 646 := @join r0588Packed 588 r0588Den 1536 768 404 621 25 r0588Part2 r0588Part3
private theorem r0588S0N2708 : Budget r0588Packed 588 r0588Den 0 2708 1402 := @join r0588Packed 588 r0588Den 0 1536 1172 756 646 r0588S0N1536 r0588S1536N1172
theorem r0588 : (∑ j : Row, |coeff 588 j|) ≤ 8/10^11 :=
  close_row 588 (p:=r0588Packed) (d:=r0588Den) (b:=1402) r0588Bits r0588Scale (by decide) r0588S0N2708
#print axioms r0588
end HopfSpec.MixedReport.FrozenRows.RowBatch
