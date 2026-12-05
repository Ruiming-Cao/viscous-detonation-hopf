import Round2uBatch2582P0
import Round2uBatch2582P1
import Round2uBatch2582P2
import Round2uBatch2582P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2582S0N1536 : Budget r2582Packed 2582 r2582Den 0 1536 96 := @join r2582Packed 2582 r2582Den 0 768 768 48 48 r2582Part0 r2582Part1
private theorem r2582S1536N1172 : Budget r2582Packed 2582 r2582Den 1536 1172 4260 := @join r2582Packed 2582 r2582Den 1536 768 404 48 4212 r2582Part2 r2582Part3
private theorem r2582S0N2708 : Budget r2582Packed 2582 r2582Den 0 2708 4356 := @join r2582Packed 2582 r2582Den 0 1536 1172 96 4260 r2582S0N1536 r2582S1536N1172
theorem r2582 : (∑ j : Row, |coeff 2582 j|) ≤ 8/10^11 :=
  close_row 2582 (p:=r2582Packed) (d:=r2582Den) (b:=4356) r2582Bits r2582Scale (by decide) r2582S0N2708
#print axioms r2582
end HopfSpec.MixedReport.FrozenRows.RowBatch
