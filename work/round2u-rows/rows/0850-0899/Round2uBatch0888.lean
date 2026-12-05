import Round2uBatch0888P0
import Round2uBatch0888P1
import Round2uBatch0888P2
import Round2uBatch0888P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0888S0N1536 : Budget r0888Packed 888 r0888Den 0 1536 567 := @join r0888Packed 888 r0888Den 0 768 768 48 519 r0888Part0 r0888Part1
private theorem r0888S1536N1172 : Budget r0888Packed 888 r0888Den 1536 1172 595 := @join r0888Packed 888 r0888Den 1536 768 404 570 25 r0888Part2 r0888Part3
private theorem r0888S0N2708 : Budget r0888Packed 888 r0888Den 0 2708 1162 := @join r0888Packed 888 r0888Den 0 1536 1172 567 595 r0888S0N1536 r0888S1536N1172
theorem r0888 : (∑ j : Row, |coeff 888 j|) ≤ 8/10^11 :=
  close_row 888 (p:=r0888Packed) (d:=r0888Den) (b:=1162) r0888Bits r0888Scale (by decide) r0888S0N2708
#print axioms r0888
end HopfSpec.MixedReport.FrozenRows.RowBatch
