import Round2uBatch2578P0
import Round2uBatch2578P1
import Round2uBatch2578P2
import Round2uBatch2578P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2578S0N1536 : Budget r2578Packed 2578 r2578Den 0 1536 96 := @join r2578Packed 2578 r2578Den 0 768 768 48 48 r2578Part0 r2578Part1
private theorem r2578S1536N1172 : Budget r2578Packed 2578 r2578Den 1536 1172 5029 := @join r2578Packed 2578 r2578Den 1536 768 404 48 4981 r2578Part2 r2578Part3
private theorem r2578S0N2708 : Budget r2578Packed 2578 r2578Den 0 2708 5125 := @join r2578Packed 2578 r2578Den 0 1536 1172 96 5029 r2578S0N1536 r2578S1536N1172
theorem r2578 : (∑ j : Row, |coeff 2578 j|) ≤ 8/10^11 :=
  close_row 2578 (p:=r2578Packed) (d:=r2578Den) (b:=5125) r2578Bits r2578Scale (by decide) r2578S0N2708
#print axioms r2578
end HopfSpec.MixedReport.FrozenRows.RowBatch
