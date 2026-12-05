import Round2uBatch1550P0
import Round2uBatch1550P1
import Round2uBatch1550P2
import Round2uBatch1550P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1550S0N1536 : Budget r1550Packed 1550 r1550Den 0 1536 97 := @join r1550Packed 1550 r1550Den 0 768 768 48 49 r1550Part0 r1550Part1
private theorem r1550S1536N1172 : Budget r1550Packed 1550 r1550Den 1536 1172 2281 := @join r1550Packed 1550 r1550Den 1536 768 404 2256 25 r1550Part2 r1550Part3
private theorem r1550S0N2708 : Budget r1550Packed 1550 r1550Den 0 2708 2378 := @join r1550Packed 1550 r1550Den 0 1536 1172 97 2281 r1550S0N1536 r1550S1536N1172
theorem r1550 : (∑ j : Row, |coeff 1550 j|) ≤ 8/10^11 :=
  close_row 1550 (p:=r1550Packed) (d:=r1550Den) (b:=2378) r1550Bits r1550Scale (by decide) r1550S0N2708
#print axioms r1550
end HopfSpec.MixedReport.FrozenRows.RowBatch
