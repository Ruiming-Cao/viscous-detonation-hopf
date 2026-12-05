import Round2uBatch1578P0
import Round2uBatch1578P1
import Round2uBatch1578P2
import Round2uBatch1578P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1578S0N1536 : Budget r1578Packed 1578 r1578Den 0 1536 96 := @join r1578Packed 1578 r1578Den 0 768 768 48 48 r1578Part0 r1578Part1
private theorem r1578S1536N1172 : Budget r1578Packed 1578 r1578Den 1536 1172 2069 := @join r1578Packed 1578 r1578Den 1536 768 404 2044 25 r1578Part2 r1578Part3
private theorem r1578S0N2708 : Budget r1578Packed 1578 r1578Den 0 2708 2165 := @join r1578Packed 1578 r1578Den 0 1536 1172 96 2069 r1578S0N1536 r1578S1536N1172
theorem r1578 : (∑ j : Row, |coeff 1578 j|) ≤ 8/10^11 :=
  close_row 1578 (p:=r1578Packed) (d:=r1578Den) (b:=2165) r1578Bits r1578Scale (by decide) r1578S0N2708
#print axioms r1578
end HopfSpec.MixedReport.FrozenRows.RowBatch
