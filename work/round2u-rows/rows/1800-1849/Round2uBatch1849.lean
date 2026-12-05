import Round2uBatch1849P0
import Round2uBatch1849P1
import Round2uBatch1849P2
import Round2uBatch1849P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1849S0N1536 : Budget r1849Packed 1849 r1849Den 0 1536 96 := @join r1849Packed 1849 r1849Den 0 768 768 48 48 r1849Part0 r1849Part1
private theorem r1849S1536N1172 : Budget r1849Packed 1849 r1849Den 1536 1172 714 := @join r1849Packed 1849 r1849Den 1536 768 404 689 25 r1849Part2 r1849Part3
private theorem r1849S0N2708 : Budget r1849Packed 1849 r1849Den 0 2708 810 := @join r1849Packed 1849 r1849Den 0 1536 1172 96 714 r1849S0N1536 r1849S1536N1172
theorem r1849 : (∑ j : Row, |coeff 1849 j|) ≤ 8/10^11 :=
  close_row 1849 (p:=r1849Packed) (d:=r1849Den) (b:=810) r1849Bits r1849Scale (by decide) r1849S0N2708
#print axioms r1849
end HopfSpec.MixedReport.FrozenRows.RowBatch
