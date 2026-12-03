import Round2uBatch0161P0
import Round2uBatch0161P1
import Round2uBatch0161P2
import Round2uBatch0161P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0161S0N1536 : Budget r0161Packed 161 r0161Den 0 1536 2347 := @join r0161Packed 161 r0161Den 0 768 768 1030 1317 r0161Part0 r0161Part1
private theorem r0161S1536N1172 : Budget r0161Packed 161 r0161Den 1536 1172 1390 := @join r0161Packed 161 r0161Den 1536 768 404 1365 25 r0161Part2 r0161Part3
private theorem r0161S0N2708 : Budget r0161Packed 161 r0161Den 0 2708 3737 := @join r0161Packed 161 r0161Den 0 1536 1172 2347 1390 r0161S0N1536 r0161S1536N1172
theorem r0161 : (∑ j : Row, |coeff 161 j|) ≤ 8/10^11 :=
  close_row 161 (p:=r0161Packed) (d:=r0161Den) (b:=3737) r0161Bits r0161Scale (by decide) r0161S0N2708
#print axioms r0161
end HopfSpec.MixedReport.FrozenRows.RowBatch
