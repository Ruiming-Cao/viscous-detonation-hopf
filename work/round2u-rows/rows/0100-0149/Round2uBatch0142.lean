import Round2uBatch0142P0
import Round2uBatch0142P1
import Round2uBatch0142P2
import Round2uBatch0142P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0142S0N1536 : Budget r0142Packed 142 r0142Den 0 1536 4287 := @join r0142Packed 142 r0142Den 0 768 768 1918 2369 r0142Part0 r0142Part1
private theorem r0142S1536N1172 : Budget r0142Packed 142 r0142Den 1536 1172 2352 := @join r0142Packed 142 r0142Den 1536 768 404 2326 26 r0142Part2 r0142Part3
private theorem r0142S0N2708 : Budget r0142Packed 142 r0142Den 0 2708 6639 := @join r0142Packed 142 r0142Den 0 1536 1172 4287 2352 r0142S0N1536 r0142S1536N1172
theorem r0142 : (∑ j : Row, |coeff 142 j|) ≤ 8/10^11 :=
  close_row 142 (p:=r0142Packed) (d:=r0142Den) (b:=6639) r0142Bits r0142Scale (by decide) r0142S0N2708
#print axioms r0142
end HopfSpec.MixedReport.FrozenRows.RowBatch
