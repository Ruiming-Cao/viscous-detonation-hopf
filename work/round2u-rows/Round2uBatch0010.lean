import Round2uBatch0010P0
import Round2uBatch0010P1
import Round2uBatch0010P2
import Round2uBatch0010P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0010S0N1536 : Budget r0010Packed 10 r0010Den 0 1536 4446 := @join r0010Packed 10 r0010Den 0 768 768 2241 2205 r0010Part0 r0010Part1
private theorem r0010S1536N1172 : Budget r0010Packed 10 r0010Den 1536 1172 2289 := @join r0010Packed 10 r0010Den 1536 768 404 2264 25 r0010Part2 r0010Part3
private theorem r0010S0N2708 : Budget r0010Packed 10 r0010Den 0 2708 6735 := @join r0010Packed 10 r0010Den 0 1536 1172 4446 2289 r0010S0N1536 r0010S1536N1172
theorem r0010 : (∑ j : Row, |coeff 10 j|) ≤ 8/10^11 :=
  close_row 10 (p:=r0010Packed) (d:=r0010Den) (b:=6735) r0010Bits r0010Scale (by decide) r0010S0N2708
#print axioms r0010
end HopfSpec.MixedReport.FrozenRows.RowBatch
