import Round2uBatch0215P0
import Round2uBatch0215P1
import Round2uBatch0215P2
import Round2uBatch0215P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0215S0N1536 : Budget r0215Packed 215 r0215Den 0 1536 1331 := @join r0215Packed 215 r0215Den 0 768 768 588 743 r0215Part0 r0215Part1
private theorem r0215S1536N1172 : Budget r0215Packed 215 r0215Den 1536 1172 767 := @join r0215Packed 215 r0215Den 1536 768 404 742 25 r0215Part2 r0215Part3
private theorem r0215S0N2708 : Budget r0215Packed 215 r0215Den 0 2708 2098 := @join r0215Packed 215 r0215Den 0 1536 1172 1331 767 r0215S0N1536 r0215S1536N1172
theorem r0215 : (∑ j : Row, |coeff 215 j|) ≤ 8/10^11 :=
  close_row 215 (p:=r0215Packed) (d:=r0215Den) (b:=2098) r0215Bits r0215Scale (by decide) r0215S0N2708
#print axioms r0215
end HopfSpec.MixedReport.FrozenRows.RowBatch
