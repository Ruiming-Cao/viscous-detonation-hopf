import Round2uBatch2396P0
import Round2uBatch2396P1
import Round2uBatch2396P2
import Round2uBatch2396P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2396S0N1536 : Budget r2396Packed 2396 r2396Den 0 1536 96 := @join r2396Packed 2396 r2396Den 0 768 768 48 48 r2396Part0 r2396Part1
private theorem r2396S1536N1172 : Budget r2396Packed 2396 r2396Den 1536 1172 514 := @join r2396Packed 2396 r2396Den 1536 768 404 48 466 r2396Part2 r2396Part3
private theorem r2396S0N2708 : Budget r2396Packed 2396 r2396Den 0 2708 610 := @join r2396Packed 2396 r2396Den 0 1536 1172 96 514 r2396S0N1536 r2396S1536N1172
theorem r2396 : (∑ j : Row, |coeff 2396 j|) ≤ 8/10^11 :=
  close_row 2396 (p:=r2396Packed) (d:=r2396Den) (b:=610) r2396Bits r2396Scale (by decide) r2396S0N2708
#print axioms r2396
end HopfSpec.MixedReport.FrozenRows.RowBatch
