import Round2uBatch0563P0
import Round2uBatch0563P1
import Round2uBatch0563P2
import Round2uBatch0563P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0563S0N1536 : Budget r0563Packed 563 r0563Den 0 1536 1028 := @join r0563Packed 563 r0563Den 0 768 768 279 749 r0563Part0 r0563Part1
private theorem r0563S1536N1172 : Budget r0563Packed 563 r0563Den 1536 1172 772 := @join r0563Packed 563 r0563Den 1536 768 404 747 25 r0563Part2 r0563Part3
private theorem r0563S0N2708 : Budget r0563Packed 563 r0563Den 0 2708 1800 := @join r0563Packed 563 r0563Den 0 1536 1172 1028 772 r0563S0N1536 r0563S1536N1172
theorem r0563 : (∑ j : Row, |coeff 563 j|) ≤ 8/10^11 :=
  close_row 563 (p:=r0563Packed) (d:=r0563Den) (b:=1800) r0563Bits r0563Scale (by decide) r0563S0N2708
#print axioms r0563
end HopfSpec.MixedReport.FrozenRows.RowBatch
