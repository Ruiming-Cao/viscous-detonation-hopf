import Round2uBatch2010P0
import Round2uBatch2010P1
import Round2uBatch2010P2
import Round2uBatch2010P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2010S0N1536 : Budget r2010Packed 2010 r2010Den 0 1536 96 := @join r2010Packed 2010 r2010Den 0 768 768 48 48 r2010Part0 r2010Part1
private theorem r2010S1536N1172 : Budget r2010Packed 2010 r2010Den 1536 1172 696 := @join r2010Packed 2010 r2010Den 1536 768 404 670 26 r2010Part2 r2010Part3
private theorem r2010S0N2708 : Budget r2010Packed 2010 r2010Den 0 2708 792 := @join r2010Packed 2010 r2010Den 0 1536 1172 96 696 r2010S0N1536 r2010S1536N1172
theorem r2010 : (∑ j : Row, |coeff 2010 j|) ≤ 8/10^11 :=
  close_row 2010 (p:=r2010Packed) (d:=r2010Den) (b:=792) r2010Bits r2010Scale (by decide) r2010S0N2708
#print axioms r2010
end HopfSpec.MixedReport.FrozenRows.RowBatch
