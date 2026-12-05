import Round2uBatch2304P0
import Round2uBatch2304P1
import Round2uBatch2304P2
import Round2uBatch2304P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2304S0N1536 : Budget r2304Packed 2304 r2304Den 0 1536 96 := @join r2304Packed 2304 r2304Den 0 768 768 48 48 r2304Part0 r2304Part1
private theorem r2304S1536N1172 : Budget r2304Packed 2304 r2304Den 1536 1172 141 := @join r2304Packed 2304 r2304Den 1536 768 404 54 87 r2304Part2 r2304Part3
private theorem r2304S0N2708 : Budget r2304Packed 2304 r2304Den 0 2708 237 := @join r2304Packed 2304 r2304Den 0 1536 1172 96 141 r2304S0N1536 r2304S1536N1172
theorem r2304 : (∑ j : Row, |coeff 2304 j|) ≤ 8/10^11 :=
  close_row 2304 (p:=r2304Packed) (d:=r2304Den) (b:=237) r2304Bits r2304Scale (by decide) r2304S0N2708
#print axioms r2304
end HopfSpec.MixedReport.FrozenRows.RowBatch
