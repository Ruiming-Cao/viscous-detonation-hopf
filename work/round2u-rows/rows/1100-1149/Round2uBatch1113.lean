import Round2uBatch1113P0
import Round2uBatch1113P1
import Round2uBatch1113P2
import Round2uBatch1113P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1113S0N1536 : Budget r1113Packed 1113 r1113Den 0 1536 886 := @join r1113Packed 1113 r1113Den 0 768 768 48 838 r1113Part0 r1113Part1
private theorem r1113S1536N1172 : Budget r1113Packed 1113 r1113Den 1536 1172 1373 := @join r1113Packed 1113 r1113Den 1536 768 404 1348 25 r1113Part2 r1113Part3
private theorem r1113S0N2708 : Budget r1113Packed 1113 r1113Den 0 2708 2259 := @join r1113Packed 1113 r1113Den 0 1536 1172 886 1373 r1113S0N1536 r1113S1536N1172
theorem r1113 : (∑ j : Row, |coeff 1113 j|) ≤ 8/10^11 :=
  close_row 1113 (p:=r1113Packed) (d:=r1113Den) (b:=2259) r1113Bits r1113Scale (by decide) r1113S0N2708
#print axioms r1113
end HopfSpec.MixedReport.FrozenRows.RowBatch
