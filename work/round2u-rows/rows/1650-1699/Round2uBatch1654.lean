import Round2uBatch1654P0
import Round2uBatch1654P1
import Round2uBatch1654P2
import Round2uBatch1654P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1654S0N1536 : Budget r1654Packed 1654 r1654Den 0 1536 96 := @join r1654Packed 1654 r1654Den 0 768 768 48 48 r1654Part0 r1654Part1
private theorem r1654S1536N1172 : Budget r1654Packed 1654 r1654Den 1536 1172 1908 := @join r1654Packed 1654 r1654Den 1536 768 404 1882 26 r1654Part2 r1654Part3
private theorem r1654S0N2708 : Budget r1654Packed 1654 r1654Den 0 2708 2004 := @join r1654Packed 1654 r1654Den 0 1536 1172 96 1908 r1654S0N1536 r1654S1536N1172
theorem r1654 : (∑ j : Row, |coeff 1654 j|) ≤ 8/10^11 :=
  close_row 1654 (p:=r1654Packed) (d:=r1654Den) (b:=2004) r1654Bits r1654Scale (by decide) r1654S0N2708
#print axioms r1654
end HopfSpec.MixedReport.FrozenRows.RowBatch
