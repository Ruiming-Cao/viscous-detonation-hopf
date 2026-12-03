import Round2uBatch0568P0
import Round2uBatch0568P1
import Round2uBatch0568P2
import Round2uBatch0568P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0568S0N1536 : Budget r0568Packed 568 r0568Den 0 1536 786 := @join r0568Packed 568 r0568Den 0 768 768 181 605 r0568Part0 r0568Part1
private theorem r0568S1536N1172 : Budget r0568Packed 568 r0568Den 1536 1172 645 := @join r0568Packed 568 r0568Den 1536 768 404 620 25 r0568Part2 r0568Part3
private theorem r0568S0N2708 : Budget r0568Packed 568 r0568Den 0 2708 1431 := @join r0568Packed 568 r0568Den 0 1536 1172 786 645 r0568S0N1536 r0568S1536N1172
theorem r0568 : (∑ j : Row, |coeff 568 j|) ≤ 8/10^11 :=
  close_row 568 (p:=r0568Packed) (d:=r0568Den) (b:=1431) r0568Bits r0568Scale (by decide) r0568S0N2708
#print axioms r0568
end HopfSpec.MixedReport.FrozenRows.RowBatch
