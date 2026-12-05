import Round2uBatch2622P0
import Round2uBatch2622P1
import Round2uBatch2622P2
import Round2uBatch2622P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2622S0N1536 : Budget r2622Packed 2622 r2622Den 0 1536 96 := @join r2622Packed 2622 r2622Den 0 768 768 48 48 r2622Part0 r2622Part1
private theorem r2622S1536N1172 : Budget r2622Packed 2622 r2622Den 1536 1172 3857 := @join r2622Packed 2622 r2622Den 1536 768 404 48 3809 r2622Part2 r2622Part3
private theorem r2622S0N2708 : Budget r2622Packed 2622 r2622Den 0 2708 3953 := @join r2622Packed 2622 r2622Den 0 1536 1172 96 3857 r2622S0N1536 r2622S1536N1172
theorem r2622 : (∑ j : Row, |coeff 2622 j|) ≤ 8/10^11 :=
  close_row 2622 (p:=r2622Packed) (d:=r2622Den) (b:=3953) r2622Bits r2622Scale (by decide) r2622S0N2708
#print axioms r2622
end HopfSpec.MixedReport.FrozenRows.RowBatch
