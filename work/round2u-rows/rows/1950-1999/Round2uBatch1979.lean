import Round2uBatch1979P0
import Round2uBatch1979P1
import Round2uBatch1979P2
import Round2uBatch1979P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1979S0N1536 : Budget r1979Packed 1979 r1979Den 0 1536 96 := @join r1979Packed 1979 r1979Den 0 768 768 48 48 r1979Part0 r1979Part1
private theorem r1979S1536N1172 : Budget r1979Packed 1979 r1979Den 1536 1172 374 := @join r1979Packed 1979 r1979Den 1536 768 404 349 25 r1979Part2 r1979Part3
private theorem r1979S0N2708 : Budget r1979Packed 1979 r1979Den 0 2708 470 := @join r1979Packed 1979 r1979Den 0 1536 1172 96 374 r1979S0N1536 r1979S1536N1172
theorem r1979 : (∑ j : Row, |coeff 1979 j|) ≤ 8/10^11 :=
  close_row 1979 (p:=r1979Packed) (d:=r1979Den) (b:=470) r1979Bits r1979Scale (by decide) r1979S0N2708
#print axioms r1979
end HopfSpec.MixedReport.FrozenRows.RowBatch
