import Round2uBatch1983P0
import Round2uBatch1983P1
import Round2uBatch1983P2
import Round2uBatch1983P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1983S0N1536 : Budget r1983Packed 1983 r1983Den 0 1536 96 := @join r1983Packed 1983 r1983Den 0 768 768 48 48 r1983Part0 r1983Part1
private theorem r1983S1536N1172 : Budget r1983Packed 1983 r1983Den 1536 1172 328 := @join r1983Packed 1983 r1983Den 1536 768 404 303 25 r1983Part2 r1983Part3
private theorem r1983S0N2708 : Budget r1983Packed 1983 r1983Den 0 2708 424 := @join r1983Packed 1983 r1983Den 0 1536 1172 96 328 r1983S0N1536 r1983S1536N1172
theorem r1983 : (∑ j : Row, |coeff 1983 j|) ≤ 8/10^11 :=
  close_row 1983 (p:=r1983Packed) (d:=r1983Den) (b:=424) r1983Bits r1983Scale (by decide) r1983S0N2708
#print axioms r1983
end HopfSpec.MixedReport.FrozenRows.RowBatch
