import Round2uBatch1916P0
import Round2uBatch1916P1
import Round2uBatch1916P2
import Round2uBatch1916P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1916S0N1536 : Budget r1916Packed 1916 r1916Den 0 1536 96 := @join r1916Packed 1916 r1916Den 0 768 768 48 48 r1916Part0 r1916Part1
private theorem r1916S1536N1172 : Budget r1916Packed 1916 r1916Den 1536 1172 330 := @join r1916Packed 1916 r1916Den 1536 768 404 305 25 r1916Part2 r1916Part3
private theorem r1916S0N2708 : Budget r1916Packed 1916 r1916Den 0 2708 426 := @join r1916Packed 1916 r1916Den 0 1536 1172 96 330 r1916S0N1536 r1916S1536N1172
theorem r1916 : (∑ j : Row, |coeff 1916 j|) ≤ 8/10^11 :=
  close_row 1916 (p:=r1916Packed) (d:=r1916Den) (b:=426) r1916Bits r1916Scale (by decide) r1916S0N2708
#print axioms r1916
end HopfSpec.MixedReport.FrozenRows.RowBatch
