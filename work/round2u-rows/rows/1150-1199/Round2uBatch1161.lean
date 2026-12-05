import Round2uBatch1161P0
import Round2uBatch1161P1
import Round2uBatch1161P2
import Round2uBatch1161P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1161S0N1536 : Budget r1161Packed 1161 r1161Den 0 1536 756 := @join r1161Packed 1161 r1161Den 0 768 768 48 708 r1161Part0 r1161Part1
private theorem r1161S1536N1172 : Budget r1161Packed 1161 r1161Den 1536 1172 1472 := @join r1161Packed 1161 r1161Den 1536 768 404 1447 25 r1161Part2 r1161Part3
private theorem r1161S0N2708 : Budget r1161Packed 1161 r1161Den 0 2708 2228 := @join r1161Packed 1161 r1161Den 0 1536 1172 756 1472 r1161S0N1536 r1161S1536N1172
theorem r1161 : (∑ j : Row, |coeff 1161 j|) ≤ 8/10^11 :=
  close_row 1161 (p:=r1161Packed) (d:=r1161Den) (b:=2228) r1161Bits r1161Scale (by decide) r1161S0N2708
#print axioms r1161
end HopfSpec.MixedReport.FrozenRows.RowBatch
