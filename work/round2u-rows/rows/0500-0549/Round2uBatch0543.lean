import Round2uBatch0543P0
import Round2uBatch0543P1
import Round2uBatch0543P2
import Round2uBatch0543P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0543S0N1536 : Budget r0543Packed 543 r0543Den 0 1536 1094 := @join r0543Packed 543 r0543Den 0 768 768 297 797 r0543Part0 r0543Part1
private theorem r0543S1536N1172 : Budget r0543Packed 543 r0543Den 1536 1172 809 := @join r0543Packed 543 r0543Den 1536 768 404 784 25 r0543Part2 r0543Part3
private theorem r0543S0N2708 : Budget r0543Packed 543 r0543Den 0 2708 1903 := @join r0543Packed 543 r0543Den 0 1536 1172 1094 809 r0543S0N1536 r0543S1536N1172
theorem r0543 : (∑ j : Row, |coeff 543 j|) ≤ 8/10^11 :=
  close_row 543 (p:=r0543Packed) (d:=r0543Den) (b:=1903) r0543Bits r0543Scale (by decide) r0543S0N2708
#print axioms r0543
end HopfSpec.MixedReport.FrozenRows.RowBatch
