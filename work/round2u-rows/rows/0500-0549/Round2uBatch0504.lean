import Round2uBatch0504P0
import Round2uBatch0504P1
import Round2uBatch0504P2
import Round2uBatch0504P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0504S0N1536 : Budget r0504Packed 504 r0504Den 0 1536 793 := @join r0504Packed 504 r0504Den 0 768 768 226 567 r0504Part0 r0504Part1
private theorem r0504S1536N1172 : Budget r0504Packed 504 r0504Den 1536 1172 628 := @join r0504Packed 504 r0504Den 1536 768 404 603 25 r0504Part2 r0504Part3
private theorem r0504S0N2708 : Budget r0504Packed 504 r0504Den 0 2708 1421 := @join r0504Packed 504 r0504Den 0 1536 1172 793 628 r0504S0N1536 r0504S1536N1172
theorem r0504 : (∑ j : Row, |coeff 504 j|) ≤ 8/10^11 :=
  close_row 504 (p:=r0504Packed) (d:=r0504Den) (b:=1421) r0504Bits r0504Scale (by decide) r0504S0N2708
#print axioms r0504
end HopfSpec.MixedReport.FrozenRows.RowBatch
