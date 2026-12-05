import Round2uBatch2165P0
import Round2uBatch2165P1
import Round2uBatch2165P2
import Round2uBatch2165P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2165S0N1536 : Budget r2165Packed 2165 r2165Den 0 1536 96 := @join r2165Packed 2165 r2165Den 0 768 768 48 48 r2165Part0 r2165Part1
private theorem r2165S1536N1172 : Budget r2165Packed 2165 r2165Den 1536 1172 147 := @join r2165Packed 2165 r2165Den 1536 768 404 122 25 r2165Part2 r2165Part3
private theorem r2165S0N2708 : Budget r2165Packed 2165 r2165Den 0 2708 243 := @join r2165Packed 2165 r2165Den 0 1536 1172 96 147 r2165S0N1536 r2165S1536N1172
theorem r2165 : (∑ j : Row, |coeff 2165 j|) ≤ 8/10^11 :=
  close_row 2165 (p:=r2165Packed) (d:=r2165Den) (b:=243) r2165Bits r2165Scale (by decide) r2165S0N2708
#print axioms r2165
end HopfSpec.MixedReport.FrozenRows.RowBatch
