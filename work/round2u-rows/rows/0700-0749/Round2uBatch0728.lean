import Round2uBatch0728P0
import Round2uBatch0728P1
import Round2uBatch0728P2
import Round2uBatch0728P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0728S0N1536 : Budget r0728Packed 728 r0728Den 0 1536 652 := @join r0728Packed 728 r0728Den 0 768 768 81 571 r0728Part0 r0728Part1
private theorem r0728S1536N1172 : Budget r0728Packed 728 r0728Den 1536 1172 637 := @join r0728Packed 728 r0728Den 1536 768 404 612 25 r0728Part2 r0728Part3
private theorem r0728S0N2708 : Budget r0728Packed 728 r0728Den 0 2708 1289 := @join r0728Packed 728 r0728Den 0 1536 1172 652 637 r0728S0N1536 r0728S1536N1172
theorem r0728 : (∑ j : Row, |coeff 728 j|) ≤ 8/10^11 :=
  close_row 728 (p:=r0728Packed) (d:=r0728Den) (b:=1289) r0728Bits r0728Scale (by decide) r0728S0N2708
#print axioms r0728
end HopfSpec.MixedReport.FrozenRows.RowBatch
