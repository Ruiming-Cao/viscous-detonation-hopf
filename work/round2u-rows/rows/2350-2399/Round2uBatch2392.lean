import Round2uBatch2392P0
import Round2uBatch2392P1
import Round2uBatch2392P2
import Round2uBatch2392P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2392S0N1536 : Budget r2392Packed 2392 r2392Den 0 1536 96 := @join r2392Packed 2392 r2392Den 0 768 768 48 48 r2392Part0 r2392Part1
private theorem r2392S1536N1172 : Budget r2392Packed 2392 r2392Den 1536 1172 449 := @join r2392Packed 2392 r2392Den 1536 768 404 48 401 r2392Part2 r2392Part3
private theorem r2392S0N2708 : Budget r2392Packed 2392 r2392Den 0 2708 545 := @join r2392Packed 2392 r2392Den 0 1536 1172 96 449 r2392S0N1536 r2392S1536N1172
theorem r2392 : (∑ j : Row, |coeff 2392 j|) ≤ 8/10^11 :=
  close_row 2392 (p:=r2392Packed) (d:=r2392Den) (b:=545) r2392Bits r2392Scale (by decide) r2392S0N2708
#print axioms r2392
end HopfSpec.MixedReport.FrozenRows.RowBatch
