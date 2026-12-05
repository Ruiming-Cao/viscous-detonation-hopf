import Round2uBatch1392P0
import Round2uBatch1392P1
import Round2uBatch1392P2
import Round2uBatch1392P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1392S0N1536 : Budget r1392Packed 1392 r1392Den 0 1536 215 := @join r1392Packed 1392 r1392Den 0 768 768 48 167 r1392Part0 r1392Part1
private theorem r1392S1536N1172 : Budget r1392Packed 1392 r1392Den 1536 1172 588 := @join r1392Packed 1392 r1392Den 1536 768 404 563 25 r1392Part2 r1392Part3
private theorem r1392S0N2708 : Budget r1392Packed 1392 r1392Den 0 2708 803 := @join r1392Packed 1392 r1392Den 0 1536 1172 215 588 r1392S0N1536 r1392S1536N1172
theorem r1392 : (∑ j : Row, |coeff 1392 j|) ≤ 8/10^11 :=
  close_row 1392 (p:=r1392Packed) (d:=r1392Den) (b:=803) r1392Bits r1392Scale (by decide) r1392S0N2708
#print axioms r1392
end HopfSpec.MixedReport.FrozenRows.RowBatch
