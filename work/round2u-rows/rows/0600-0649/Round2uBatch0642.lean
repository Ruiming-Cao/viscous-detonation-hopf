import Round2uBatch0642P0
import Round2uBatch0642P1
import Round2uBatch0642P2
import Round2uBatch0642P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0642S0N1536 : Budget r0642Packed 642 r0642Den 0 1536 2769 := @join r0642Packed 642 r0642Den 0 768 768 439 2330 r0642Part0 r0642Part1
private theorem r0642S1536N1172 : Budget r0642Packed 642 r0642Den 1536 1172 2231 := @join r0642Packed 642 r0642Den 1536 768 404 2204 27 r0642Part2 r0642Part3
private theorem r0642S0N2708 : Budget r0642Packed 642 r0642Den 0 2708 5000 := @join r0642Packed 642 r0642Den 0 1536 1172 2769 2231 r0642S0N1536 r0642S1536N1172
theorem r0642 : (∑ j : Row, |coeff 642 j|) ≤ 8/10^11 :=
  close_row 642 (p:=r0642Packed) (d:=r0642Den) (b:=5000) r0642Bits r0642Scale (by decide) r0642S0N2708
#print axioms r0642
end HopfSpec.MixedReport.FrozenRows.RowBatch
