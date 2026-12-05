import Round2uBatch2132P0
import Round2uBatch2132P1
import Round2uBatch2132P2
import Round2uBatch2132P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2132S0N1536 : Budget r2132Packed 2132 r2132Den 0 1536 96 := @join r2132Packed 2132 r2132Den 0 768 768 48 48 r2132Part0 r2132Part1
private theorem r2132S1536N1172 : Budget r2132Packed 2132 r2132Den 1536 1172 133 := @join r2132Packed 2132 r2132Den 1536 768 404 108 25 r2132Part2 r2132Part3
private theorem r2132S0N2708 : Budget r2132Packed 2132 r2132Den 0 2708 229 := @join r2132Packed 2132 r2132Den 0 1536 1172 96 133 r2132S0N1536 r2132S1536N1172
theorem r2132 : (∑ j : Row, |coeff 2132 j|) ≤ 8/10^11 :=
  close_row 2132 (p:=r2132Packed) (d:=r2132Den) (b:=229) r2132Bits r2132Scale (by decide) r2132S0N2708
#print axioms r2132
end HopfSpec.MixedReport.FrozenRows.RowBatch
