import Round2uBatch2166P0
import Round2uBatch2166P1
import Round2uBatch2166P2
import Round2uBatch2166P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2166S0N1536 : Budget r2166Packed 2166 r2166Den 0 1536 96 := @join r2166Packed 2166 r2166Den 0 768 768 48 48 r2166Part0 r2166Part1
private theorem r2166S1536N1172 : Budget r2166Packed 2166 r2166Den 1536 1172 225 := @join r2166Packed 2166 r2166Den 1536 768 404 200 25 r2166Part2 r2166Part3
private theorem r2166S0N2708 : Budget r2166Packed 2166 r2166Den 0 2708 321 := @join r2166Packed 2166 r2166Den 0 1536 1172 96 225 r2166S0N1536 r2166S1536N1172
theorem r2166 : (∑ j : Row, |coeff 2166 j|) ≤ 8/10^11 :=
  close_row 2166 (p:=r2166Packed) (d:=r2166Den) (b:=321) r2166Bits r2166Scale (by decide) r2166S0N2708
#print axioms r2166
end HopfSpec.MixedReport.FrozenRows.RowBatch
