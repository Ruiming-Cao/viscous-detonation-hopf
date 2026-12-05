import Round2uBatch2104P0
import Round2uBatch2104P1
import Round2uBatch2104P2
import Round2uBatch2104P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2104S0N1536 : Budget r2104Packed 2104 r2104Den 0 1536 96 := @join r2104Packed 2104 r2104Den 0 768 768 48 48 r2104Part0 r2104Part1
private theorem r2104S1536N1172 : Budget r2104Packed 2104 r2104Den 1536 1172 142 := @join r2104Packed 2104 r2104Den 1536 768 404 117 25 r2104Part2 r2104Part3
private theorem r2104S0N2708 : Budget r2104Packed 2104 r2104Den 0 2708 238 := @join r2104Packed 2104 r2104Den 0 1536 1172 96 142 r2104S0N1536 r2104S1536N1172
theorem r2104 : (∑ j : Row, |coeff 2104 j|) ≤ 8/10^11 :=
  close_row 2104 (p:=r2104Packed) (d:=r2104Den) (b:=238) r2104Bits r2104Scale (by decide) r2104S0N2708
#print axioms r2104
end HopfSpec.MixedReport.FrozenRows.RowBatch
