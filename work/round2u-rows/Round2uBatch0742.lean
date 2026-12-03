import Round2uBatch0742P0
import Round2uBatch0742P1
import Round2uBatch0742P2
import Round2uBatch0742P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0742S0N1536 : Budget r0742Packed 742 r0742Den 0 1536 2383 := @join r0742Packed 742 r0742Den 0 768 768 168 2215 r0742Part0 r0742Part1
private theorem r0742S1536N1172 : Budget r0742Packed 742 r0742Den 1536 1172 2528 := @join r0742Packed 742 r0742Den 1536 768 404 2503 25 r0742Part2 r0742Part3
private theorem r0742S0N2708 : Budget r0742Packed 742 r0742Den 0 2708 4911 := @join r0742Packed 742 r0742Den 0 1536 1172 2383 2528 r0742S0N1536 r0742S1536N1172
theorem r0742 : (∑ j : Row, |coeff 742 j|) ≤ 8/10^11 :=
  close_row 742 (p:=r0742Packed) (d:=r0742Den) (b:=4911) r0742Bits r0742Scale (by decide) r0742S0N2708
#print axioms r0742
end HopfSpec.MixedReport.FrozenRows.RowBatch
