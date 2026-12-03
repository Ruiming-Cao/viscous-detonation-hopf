import Round2uBatch0031P0
import Round2uBatch0031P1
import Round2uBatch0031P2
import Round2uBatch0031P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0031S0N1536 : Budget r0031Packed 31 r0031Den 0 1536 1489 := @join r0031Packed 31 r0031Den 0 768 768 741 748 r0031Part0 r0031Part1
private theorem r0031S1536N1172 : Budget r0031Packed 31 r0031Den 1536 1172 852 := @join r0031Packed 31 r0031Den 1536 768 404 827 25 r0031Part2 r0031Part3
private theorem r0031S0N2708 : Budget r0031Packed 31 r0031Den 0 2708 2341 := @join r0031Packed 31 r0031Den 0 1536 1172 1489 852 r0031S0N1536 r0031S1536N1172
theorem r0031 : (∑ j : Row, |coeff 31 j|) ≤ 8/10^11 :=
  close_row 31 (p:=r0031Packed) (d:=r0031Den) (b:=2341) r0031Bits r0031Scale (by decide) r0031S0N2708
#print axioms r0031
end HopfSpec.MixedReport.FrozenRows.RowBatch
