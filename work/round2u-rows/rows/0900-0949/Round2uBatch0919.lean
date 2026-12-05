import Round2uBatch0919P0
import Round2uBatch0919P1
import Round2uBatch0919P2
import Round2uBatch0919P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0919S0N1536 : Budget r0919Packed 919 r0919Den 0 1536 688 := @join r0919Packed 919 r0919Den 0 768 768 48 640 r0919Part0 r0919Part1
private theorem r0919S1536N1172 : Budget r0919Packed 919 r0919Den 1536 1172 793 := @join r0919Packed 919 r0919Den 1536 768 404 768 25 r0919Part2 r0919Part3
private theorem r0919S0N2708 : Budget r0919Packed 919 r0919Den 0 2708 1481 := @join r0919Packed 919 r0919Den 0 1536 1172 688 793 r0919S0N1536 r0919S1536N1172
theorem r0919 : (∑ j : Row, |coeff 919 j|) ≤ 8/10^11 :=
  close_row 919 (p:=r0919Packed) (d:=r0919Den) (b:=1481) r0919Bits r0919Scale (by decide) r0919S0N2708
#print axioms r0919
end HopfSpec.MixedReport.FrozenRows.RowBatch
