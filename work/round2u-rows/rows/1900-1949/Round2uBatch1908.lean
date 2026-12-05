import Round2uBatch1908P0
import Round2uBatch1908P1
import Round2uBatch1908P2
import Round2uBatch1908P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1908S0N1536 : Budget r1908Packed 1908 r1908Den 0 1536 96 := @join r1908Packed 1908 r1908Den 0 768 768 48 48 r1908Part0 r1908Part1
private theorem r1908S1536N1172 : Budget r1908Packed 1908 r1908Den 1536 1172 318 := @join r1908Packed 1908 r1908Den 1536 768 404 293 25 r1908Part2 r1908Part3
private theorem r1908S0N2708 : Budget r1908Packed 1908 r1908Den 0 2708 414 := @join r1908Packed 1908 r1908Den 0 1536 1172 96 318 r1908S0N1536 r1908S1536N1172
theorem r1908 : (∑ j : Row, |coeff 1908 j|) ≤ 8/10^11 :=
  close_row 1908 (p:=r1908Packed) (d:=r1908Den) (b:=414) r1908Bits r1908Scale (by decide) r1908S0N2708
#print axioms r1908
end HopfSpec.MixedReport.FrozenRows.RowBatch
