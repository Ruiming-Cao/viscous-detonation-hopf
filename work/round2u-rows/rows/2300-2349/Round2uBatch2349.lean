import Round2uBatch2349P0
import Round2uBatch2349P1
import Round2uBatch2349P2
import Round2uBatch2349P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2349S0N1536 : Budget r2349Packed 2349 r2349Den 0 1536 96 := @join r2349Packed 2349 r2349Den 0 768 768 48 48 r2349Part0 r2349Part1
private theorem r2349S1536N1172 : Budget r2349Packed 2349 r2349Den 1536 1172 417 := @join r2349Packed 2349 r2349Den 1536 768 404 48 369 r2349Part2 r2349Part3
private theorem r2349S0N2708 : Budget r2349Packed 2349 r2349Den 0 2708 513 := @join r2349Packed 2349 r2349Den 0 1536 1172 96 417 r2349S0N1536 r2349S1536N1172
theorem r2349 : (∑ j : Row, |coeff 2349 j|) ≤ 8/10^11 :=
  close_row 2349 (p:=r2349Packed) (d:=r2349Den) (b:=513) r2349Bits r2349Scale (by decide) r2349S0N2708
#print axioms r2349
end HopfSpec.MixedReport.FrozenRows.RowBatch
