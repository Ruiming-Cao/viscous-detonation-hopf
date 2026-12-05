import Round2uBatch2438P0
import Round2uBatch2438P1
import Round2uBatch2438P2
import Round2uBatch2438P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2438S0N1536 : Budget r2438Packed 2438 r2438Den 0 1536 96 := @join r2438Packed 2438 r2438Den 0 768 768 48 48 r2438Part0 r2438Part1
private theorem r2438S1536N1172 : Budget r2438Packed 2438 r2438Den 1536 1172 3539 := @join r2438Packed 2438 r2438Den 1536 768 404 48 3491 r2438Part2 r2438Part3
private theorem r2438S0N2708 : Budget r2438Packed 2438 r2438Den 0 2708 3635 := @join r2438Packed 2438 r2438Den 0 1536 1172 96 3539 r2438S0N1536 r2438S1536N1172
theorem r2438 : (∑ j : Row, |coeff 2438 j|) ≤ 8/10^11 :=
  close_row 2438 (p:=r2438Packed) (d:=r2438Den) (b:=3635) r2438Bits r2438Scale (by decide) r2438S0N2708
#print axioms r2438
end HopfSpec.MixedReport.FrozenRows.RowBatch
