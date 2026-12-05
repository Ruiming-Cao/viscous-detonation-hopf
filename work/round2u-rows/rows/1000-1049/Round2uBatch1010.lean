import Round2uBatch1010P0
import Round2uBatch1010P1
import Round2uBatch1010P2
import Round2uBatch1010P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1010S0N1536 : Budget r1010Packed 1010 r1010Den 0 1536 1671 := @join r1010Packed 1010 r1010Den 0 768 768 48 1623 r1010Part0 r1010Part1
private theorem r1010S1536N1172 : Budget r1010Packed 1010 r1010Den 1536 1172 2253 := @join r1010Packed 1010 r1010Den 1536 768 404 2228 25 r1010Part2 r1010Part3
private theorem r1010S0N2708 : Budget r1010Packed 1010 r1010Den 0 2708 3924 := @join r1010Packed 1010 r1010Den 0 1536 1172 1671 2253 r1010S0N1536 r1010S1536N1172
theorem r1010 : (∑ j : Row, |coeff 1010 j|) ≤ 8/10^11 :=
  close_row 1010 (p:=r1010Packed) (d:=r1010Den) (b:=3924) r1010Bits r1010Scale (by decide) r1010S0N2708
#print axioms r1010
end HopfSpec.MixedReport.FrozenRows.RowBatch
