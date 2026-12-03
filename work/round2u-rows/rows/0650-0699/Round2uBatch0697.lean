import Round2uBatch0697P0
import Round2uBatch0697P1
import Round2uBatch0697P2
import Round2uBatch0697P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0697S0N1536 : Budget r0697Packed 697 r0697Den 0 1536 1563 := @join r0697Packed 697 r0697Den 0 768 768 188 1375 r0697Part0 r0697Part1
private theorem r0697S1536N1172 : Budget r0697Packed 697 r0697Den 1536 1172 1388 := @join r0697Packed 697 r0697Den 1536 768 404 1363 25 r0697Part2 r0697Part3
private theorem r0697S0N2708 : Budget r0697Packed 697 r0697Den 0 2708 2951 := @join r0697Packed 697 r0697Den 0 1536 1172 1563 1388 r0697S0N1536 r0697S1536N1172
theorem r0697 : (∑ j : Row, |coeff 697 j|) ≤ 8/10^11 :=
  close_row 697 (p:=r0697Packed) (d:=r0697Den) (b:=2951) r0697Bits r0697Scale (by decide) r0697S0N2708
#print axioms r0697
end HopfSpec.MixedReport.FrozenRows.RowBatch
