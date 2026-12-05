import Round2uBatch2217P0
import Round2uBatch2217P1
import Round2uBatch2217P2
import Round2uBatch2217P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2217S0N1536 : Budget r2217Packed 2217 r2217Den 0 1536 96 := @join r2217Packed 2217 r2217Den 0 768 768 48 48 r2217Part0 r2217Part1
private theorem r2217S1536N1172 : Budget r2217Packed 2217 r2217Den 1536 1172 158 := @join r2217Packed 2217 r2217Den 1536 768 404 127 31 r2217Part2 r2217Part3
private theorem r2217S0N2708 : Budget r2217Packed 2217 r2217Den 0 2708 254 := @join r2217Packed 2217 r2217Den 0 1536 1172 96 158 r2217S0N1536 r2217S1536N1172
theorem r2217 : (∑ j : Row, |coeff 2217 j|) ≤ 8/10^11 :=
  close_row 2217 (p:=r2217Packed) (d:=r2217Den) (b:=254) r2217Bits r2217Scale (by decide) r2217S0N2708
#print axioms r2217
end HopfSpec.MixedReport.FrozenRows.RowBatch
