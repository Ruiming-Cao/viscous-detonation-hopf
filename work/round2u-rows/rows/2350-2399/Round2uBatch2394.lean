import Round2uBatch2394P0
import Round2uBatch2394P1
import Round2uBatch2394P2
import Round2uBatch2394P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2394S0N1536 : Budget r2394Packed 2394 r2394Den 0 1536 96 := @join r2394Packed 2394 r2394Den 0 768 768 48 48 r2394Part0 r2394Part1
private theorem r2394S1536N1172 : Budget r2394Packed 2394 r2394Den 1536 1172 1388 := @join r2394Packed 2394 r2394Den 1536 768 404 48 1340 r2394Part2 r2394Part3
private theorem r2394S0N2708 : Budget r2394Packed 2394 r2394Den 0 2708 1484 := @join r2394Packed 2394 r2394Den 0 1536 1172 96 1388 r2394S0N1536 r2394S1536N1172
theorem r2394 : (∑ j : Row, |coeff 2394 j|) ≤ 8/10^11 :=
  close_row 2394 (p:=r2394Packed) (d:=r2394Den) (b:=1484) r2394Bits r2394Scale (by decide) r2394S0N2708
#print axioms r2394
end HopfSpec.MixedReport.FrozenRows.RowBatch
