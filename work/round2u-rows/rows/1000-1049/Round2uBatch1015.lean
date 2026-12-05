import Round2uBatch1015P0
import Round2uBatch1015P1
import Round2uBatch1015P2
import Round2uBatch1015P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1015S0N1536 : Budget r1015Packed 1015 r1015Den 0 1536 602 := @join r1015Packed 1015 r1015Den 0 768 768 48 554 r1015Part0 r1015Part1
private theorem r1015S1536N1172 : Budget r1015Packed 1015 r1015Den 1536 1172 814 := @join r1015Packed 1015 r1015Den 1536 768 404 789 25 r1015Part2 r1015Part3
private theorem r1015S0N2708 : Budget r1015Packed 1015 r1015Den 0 2708 1416 := @join r1015Packed 1015 r1015Den 0 1536 1172 602 814 r1015S0N1536 r1015S1536N1172
theorem r1015 : (∑ j : Row, |coeff 1015 j|) ≤ 8/10^11 :=
  close_row 1015 (p:=r1015Packed) (d:=r1015Den) (b:=1416) r1015Bits r1015Scale (by decide) r1015S0N2708
#print axioms r1015
end HopfSpec.MixedReport.FrozenRows.RowBatch
