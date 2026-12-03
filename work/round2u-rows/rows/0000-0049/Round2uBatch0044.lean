import Round2uBatch0044P0
import Round2uBatch0044P1
import Round2uBatch0044P2
import Round2uBatch0044P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0044S0N1536 : Budget r0044Packed 44 r0044Den 0 1536 1121 := @join r0044Packed 44 r0044Den 0 768 768 514 607 r0044Part0 r0044Part1
private theorem r0044S1536N1172 : Budget r0044Packed 44 r0044Den 1536 1172 631 := @join r0044Packed 44 r0044Den 1536 768 404 606 25 r0044Part2 r0044Part3
private theorem r0044S0N2708 : Budget r0044Packed 44 r0044Den 0 2708 1752 := @join r0044Packed 44 r0044Den 0 1536 1172 1121 631 r0044S0N1536 r0044S1536N1172
theorem r0044 : (∑ j : Row, |coeff 44 j|) ≤ 8/10^11 :=
  close_row 44 (p:=r0044Packed) (d:=r0044Den) (b:=1752) r0044Bits r0044Scale (by decide) r0044S0N2708
#print axioms r0044
end HopfSpec.MixedReport.FrozenRows.RowBatch
