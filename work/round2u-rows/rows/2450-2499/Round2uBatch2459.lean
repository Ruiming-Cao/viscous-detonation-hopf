import Round2uBatch2459P0
import Round2uBatch2459P1
import Round2uBatch2459P2
import Round2uBatch2459P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2459S0N1536 : Budget r2459Packed 2459 r2459Den 0 1536 96 := @join r2459Packed 2459 r2459Den 0 768 768 48 48 r2459Part0 r2459Part1
private theorem r2459S1536N1172 : Budget r2459Packed 2459 r2459Den 1536 1172 1546 := @join r2459Packed 2459 r2459Den 1536 768 404 48 1498 r2459Part2 r2459Part3
private theorem r2459S0N2708 : Budget r2459Packed 2459 r2459Den 0 2708 1642 := @join r2459Packed 2459 r2459Den 0 1536 1172 96 1546 r2459S0N1536 r2459S1536N1172
theorem r2459 : (∑ j : Row, |coeff 2459 j|) ≤ 8/10^11 :=
  close_row 2459 (p:=r2459Packed) (d:=r2459Den) (b:=1642) r2459Bits r2459Scale (by decide) r2459S0N2708
#print axioms r2459
end HopfSpec.MixedReport.FrozenRows.RowBatch
