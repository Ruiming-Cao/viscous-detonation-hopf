import Round2uBatch0165P0
import Round2uBatch0165P1
import Round2uBatch0165P2
import Round2uBatch0165P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0165S0N1536 : Budget r0165Packed 165 r0165Den 0 1536 2286 := @join r0165Packed 165 r0165Den 0 768 768 1019 1267 r0165Part0 r0165Part1
private theorem r0165S1536N1172 : Budget r0165Packed 165 r0165Den 1536 1172 1366 := @join r0165Packed 165 r0165Den 1536 768 404 1341 25 r0165Part2 r0165Part3
private theorem r0165S0N2708 : Budget r0165Packed 165 r0165Den 0 2708 3652 := @join r0165Packed 165 r0165Den 0 1536 1172 2286 1366 r0165S0N1536 r0165S1536N1172
theorem r0165 : (∑ j : Row, |coeff 165 j|) ≤ 8/10^11 :=
  close_row 165 (p:=r0165Packed) (d:=r0165Den) (b:=3652) r0165Bits r0165Scale (by decide) r0165S0N2708
#print axioms r0165
end HopfSpec.MixedReport.FrozenRows.RowBatch
