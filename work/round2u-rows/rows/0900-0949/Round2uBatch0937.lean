import Round2uBatch0937P0
import Round2uBatch0937P1
import Round2uBatch0937P2
import Round2uBatch0937P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0937S0N1536 : Budget r0937Packed 937 r0937Den 0 1536 1132 := @join r0937Packed 937 r0937Den 0 768 768 48 1084 r0937Part0 r0937Part1
private theorem r0937S1536N1172 : Budget r0937Packed 937 r0937Den 1536 1172 1318 := @join r0937Packed 937 r0937Den 1536 768 404 1293 25 r0937Part2 r0937Part3
private theorem r0937S0N2708 : Budget r0937Packed 937 r0937Den 0 2708 2450 := @join r0937Packed 937 r0937Den 0 1536 1172 1132 1318 r0937S0N1536 r0937S1536N1172
theorem r0937 : (∑ j : Row, |coeff 937 j|) ≤ 8/10^11 :=
  close_row 937 (p:=r0937Packed) (d:=r0937Den) (b:=2450) r0937Bits r0937Scale (by decide) r0937S0N2708
#print axioms r0937
end HopfSpec.MixedReport.FrozenRows.RowBatch
