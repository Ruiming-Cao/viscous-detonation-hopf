import Round2uBatch2215P0
import Round2uBatch2215P1
import Round2uBatch2215P2
import Round2uBatch2215P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2215S0N1536 : Budget r2215Packed 2215 r2215Den 0 1536 96 := @join r2215Packed 2215 r2215Den 0 768 768 48 48 r2215Part0 r2215Part1
private theorem r2215S1536N1172 : Budget r2215Packed 2215 r2215Den 1536 1172 169 := @join r2215Packed 2215 r2215Den 1536 768 404 143 26 r2215Part2 r2215Part3
private theorem r2215S0N2708 : Budget r2215Packed 2215 r2215Den 0 2708 265 := @join r2215Packed 2215 r2215Den 0 1536 1172 96 169 r2215S0N1536 r2215S1536N1172
theorem r2215 : (∑ j : Row, |coeff 2215 j|) ≤ 8/10^11 :=
  close_row 2215 (p:=r2215Packed) (d:=r2215Den) (b:=265) r2215Bits r2215Scale (by decide) r2215S0N2708
#print axioms r2215
end HopfSpec.MixedReport.FrozenRows.RowBatch
