import Round2uBatch2629P0
import Round2uBatch2629P1
import Round2uBatch2629P2
import Round2uBatch2629P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2629S0N1536 : Budget r2629Packed 2629 r2629Den 0 1536 96 := @join r2629Packed 2629 r2629Den 0 768 768 48 48 r2629Part0 r2629Part1
private theorem r2629S1536N1172 : Budget r2629Packed 2629 r2629Den 1536 1172 1750 := @join r2629Packed 2629 r2629Den 1536 768 404 48 1702 r2629Part2 r2629Part3
private theorem r2629S0N2708 : Budget r2629Packed 2629 r2629Den 0 2708 1846 := @join r2629Packed 2629 r2629Den 0 1536 1172 96 1750 r2629S0N1536 r2629S1536N1172
theorem r2629 : (∑ j : Row, |coeff 2629 j|) ≤ 8/10^11 :=
  close_row 2629 (p:=r2629Packed) (d:=r2629Den) (b:=1846) r2629Bits r2629Scale (by decide) r2629S0N2708
#print axioms r2629
end HopfSpec.MixedReport.FrozenRows.RowBatch
