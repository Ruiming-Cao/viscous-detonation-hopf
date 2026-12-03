import Round2uBatch0027P0
import Round2uBatch0027P1
import Round2uBatch0027P2
import Round2uBatch0027P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0027S0N1536 : Budget r0027Packed 27 r0027Den 0 1536 1494 := @join r0027Packed 27 r0027Den 0 768 768 746 748 r0027Part0 r0027Part1
private theorem r0027S1536N1172 : Budget r0027Packed 27 r0027Den 1536 1172 749 := @join r0027Packed 27 r0027Den 1536 768 404 724 25 r0027Part2 r0027Part3
private theorem r0027S0N2708 : Budget r0027Packed 27 r0027Den 0 2708 2243 := @join r0027Packed 27 r0027Den 0 1536 1172 1494 749 r0027S0N1536 r0027S1536N1172
theorem r0027 : (∑ j : Row, |coeff 27 j|) ≤ 8/10^11 :=
  close_row 27 (p:=r0027Packed) (d:=r0027Den) (b:=2243) r0027Bits r0027Scale (by decide) r0027S0N2708
#print axioms r0027
end HopfSpec.MixedReport.FrozenRows.RowBatch
