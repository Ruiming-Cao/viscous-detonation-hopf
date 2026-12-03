import Round2uBatch0187P0
import Round2uBatch0187P1
import Round2uBatch0187P2
import Round2uBatch0187P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0187S0N1536 : Budget r0187Packed 187 r0187Den 0 1536 1338 := @join r0187Packed 187 r0187Den 0 768 768 608 730 r0187Part0 r0187Part1
private theorem r0187S1536N1172 : Budget r0187Packed 187 r0187Den 1536 1172 755 := @join r0187Packed 187 r0187Den 1536 768 404 730 25 r0187Part2 r0187Part3
private theorem r0187S0N2708 : Budget r0187Packed 187 r0187Den 0 2708 2093 := @join r0187Packed 187 r0187Den 0 1536 1172 1338 755 r0187S0N1536 r0187S1536N1172
theorem r0187 : (∑ j : Row, |coeff 187 j|) ≤ 8/10^11 :=
  close_row 187 (p:=r0187Packed) (d:=r0187Den) (b:=2093) r0187Bits r0187Scale (by decide) r0187S0N2708
#print axioms r0187
end HopfSpec.MixedReport.FrozenRows.RowBatch
