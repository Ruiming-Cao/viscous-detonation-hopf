import Round2uBatch2225P0
import Round2uBatch2225P1
import Round2uBatch2225P2
import Round2uBatch2225P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2225S0N1536 : Budget r2225Packed 2225 r2225Den 0 1536 96 := @join r2225Packed 2225 r2225Den 0 768 768 48 48 r2225Part0 r2225Part1
private theorem r2225S1536N1172 : Budget r2225Packed 2225 r2225Den 1536 1172 169 := @join r2225Packed 2225 r2225Den 1536 768 404 134 35 r2225Part2 r2225Part3
private theorem r2225S0N2708 : Budget r2225Packed 2225 r2225Den 0 2708 265 := @join r2225Packed 2225 r2225Den 0 1536 1172 96 169 r2225S0N1536 r2225S1536N1172
theorem r2225 : (∑ j : Row, |coeff 2225 j|) ≤ 8/10^11 :=
  close_row 2225 (p:=r2225Packed) (d:=r2225Den) (b:=265) r2225Bits r2225Scale (by decide) r2225S0N2708
#print axioms r2225
end HopfSpec.MixedReport.FrozenRows.RowBatch
