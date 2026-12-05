import Round2uBatch1237P0
import Round2uBatch1237P1
import Round2uBatch1237P2
import Round2uBatch1237P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1237S0N1536 : Budget r1237Packed 1237 r1237Den 0 1536 635 := @join r1237Packed 1237 r1237Den 0 768 768 48 587 r1237Part0 r1237Part1
private theorem r1237S1536N1172 : Budget r1237Packed 1237 r1237Den 1536 1172 1423 := @join r1237Packed 1237 r1237Den 1536 768 404 1398 25 r1237Part2 r1237Part3
private theorem r1237S0N2708 : Budget r1237Packed 1237 r1237Den 0 2708 2058 := @join r1237Packed 1237 r1237Den 0 1536 1172 635 1423 r1237S0N1536 r1237S1536N1172
theorem r1237 : (∑ j : Row, |coeff 1237 j|) ≤ 8/10^11 :=
  close_row 1237 (p:=r1237Packed) (d:=r1237Den) (b:=2058) r1237Bits r1237Scale (by decide) r1237S0N2708
#print axioms r1237
end HopfSpec.MixedReport.FrozenRows.RowBatch
