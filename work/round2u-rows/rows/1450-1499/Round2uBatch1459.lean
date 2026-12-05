import Round2uBatch1459P0
import Round2uBatch1459P1
import Round2uBatch1459P2
import Round2uBatch1459P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1459S0N1536 : Budget r1459Packed 1459 r1459Den 0 1536 194 := @join r1459Packed 1459 r1459Den 0 768 768 48 146 r1459Part0 r1459Part1
private theorem r1459S1536N1172 : Budget r1459Packed 1459 r1459Den 1536 1172 826 := @join r1459Packed 1459 r1459Den 1536 768 404 801 25 r1459Part2 r1459Part3
private theorem r1459S0N2708 : Budget r1459Packed 1459 r1459Den 0 2708 1020 := @join r1459Packed 1459 r1459Den 0 1536 1172 194 826 r1459S0N1536 r1459S1536N1172
theorem r1459 : (∑ j : Row, |coeff 1459 j|) ≤ 8/10^11 :=
  close_row 1459 (p:=r1459Packed) (d:=r1459Den) (b:=1020) r1459Bits r1459Scale (by decide) r1459S0N2708
#print axioms r1459
end HopfSpec.MixedReport.FrozenRows.RowBatch
