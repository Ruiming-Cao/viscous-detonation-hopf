import Round2uBatch0169P0
import Round2uBatch0169P1
import Round2uBatch0169P2
import Round2uBatch0169P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0169S0N1536 : Budget r0169Packed 169 r0169Den 0 1536 2310 := @join r0169Packed 169 r0169Den 0 768 768 1014 1296 r0169Part0 r0169Part1
private theorem r0169S1536N1172 : Budget r0169Packed 169 r0169Den 1536 1172 1339 := @join r0169Packed 169 r0169Den 1536 768 404 1314 25 r0169Part2 r0169Part3
private theorem r0169S0N2708 : Budget r0169Packed 169 r0169Den 0 2708 3649 := @join r0169Packed 169 r0169Den 0 1536 1172 2310 1339 r0169S0N1536 r0169S1536N1172
theorem r0169 : (∑ j : Row, |coeff 169 j|) ≤ 8/10^11 :=
  close_row 169 (p:=r0169Packed) (d:=r0169Den) (b:=3649) r0169Bits r0169Scale (by decide) r0169S0N2708
#print axioms r0169
end HopfSpec.MixedReport.FrozenRows.RowBatch
