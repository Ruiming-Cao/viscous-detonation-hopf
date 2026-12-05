import Round2uBatch2169P0
import Round2uBatch2169P1
import Round2uBatch2169P2
import Round2uBatch2169P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2169S0N1536 : Budget r2169Packed 2169 r2169Den 0 1536 96 := @join r2169Packed 2169 r2169Den 0 768 768 48 48 r2169Part0 r2169Part1
private theorem r2169S1536N1172 : Budget r2169Packed 2169 r2169Den 1536 1172 166 := @join r2169Packed 2169 r2169Den 1536 768 404 141 25 r2169Part2 r2169Part3
private theorem r2169S0N2708 : Budget r2169Packed 2169 r2169Den 0 2708 262 := @join r2169Packed 2169 r2169Den 0 1536 1172 96 166 r2169S0N1536 r2169S1536N1172
theorem r2169 : (∑ j : Row, |coeff 2169 j|) ≤ 8/10^11 :=
  close_row 2169 (p:=r2169Packed) (d:=r2169Den) (b:=262) r2169Bits r2169Scale (by decide) r2169S0N2708
#print axioms r2169
end HopfSpec.MixedReport.FrozenRows.RowBatch
