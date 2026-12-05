import Round2uBatch1018P0
import Round2uBatch1018P1
import Round2uBatch1018P2
import Round2uBatch1018P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1018S0N1536 : Budget r1018Packed 1018 r1018Den 0 1536 1741 := @join r1018Packed 1018 r1018Den 0 768 768 48 1693 r1018Part0 r1018Part1
private theorem r1018S1536N1172 : Budget r1018Packed 1018 r1018Den 1536 1172 2390 := @join r1018Packed 1018 r1018Den 1536 768 404 2365 25 r1018Part2 r1018Part3
private theorem r1018S0N2708 : Budget r1018Packed 1018 r1018Den 0 2708 4131 := @join r1018Packed 1018 r1018Den 0 1536 1172 1741 2390 r1018S0N1536 r1018S1536N1172
theorem r1018 : (∑ j : Row, |coeff 1018 j|) ≤ 8/10^11 :=
  close_row 1018 (p:=r1018Packed) (d:=r1018Den) (b:=4131) r1018Bits r1018Scale (by decide) r1018S0N2708
#print axioms r1018
end HopfSpec.MixedReport.FrozenRows.RowBatch
