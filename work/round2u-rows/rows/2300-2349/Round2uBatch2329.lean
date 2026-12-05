import Round2uBatch2329P0
import Round2uBatch2329P1
import Round2uBatch2329P2
import Round2uBatch2329P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2329S0N1536 : Budget r2329Packed 2329 r2329Den 0 1536 96 := @join r2329Packed 2329 r2329Den 0 768 768 48 48 r2329Part0 r2329Part1
private theorem r2329S1536N1172 : Budget r2329Packed 2329 r2329Den 1536 1172 339 := @join r2329Packed 2329 r2329Den 1536 768 404 48 291 r2329Part2 r2329Part3
private theorem r2329S0N2708 : Budget r2329Packed 2329 r2329Den 0 2708 435 := @join r2329Packed 2329 r2329Den 0 1536 1172 96 339 r2329S0N1536 r2329S1536N1172
theorem r2329 : (∑ j : Row, |coeff 2329 j|) ≤ 8/10^11 :=
  close_row 2329 (p:=r2329Packed) (d:=r2329Den) (b:=435) r2329Bits r2329Scale (by decide) r2329S0N2708
#print axioms r2329
end HopfSpec.MixedReport.FrozenRows.RowBatch
