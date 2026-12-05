import Round2uBatch2146P0
import Round2uBatch2146P1
import Round2uBatch2146P2
import Round2uBatch2146P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2146S0N1536 : Budget r2146Packed 2146 r2146Den 0 1536 96 := @join r2146Packed 2146 r2146Den 0 768 768 48 48 r2146Part0 r2146Part1
private theorem r2146S1536N1172 : Budget r2146Packed 2146 r2146Den 1536 1172 273 := @join r2146Packed 2146 r2146Den 1536 768 404 248 25 r2146Part2 r2146Part3
private theorem r2146S0N2708 : Budget r2146Packed 2146 r2146Den 0 2708 369 := @join r2146Packed 2146 r2146Den 0 1536 1172 96 273 r2146S0N1536 r2146S1536N1172
theorem r2146 : (∑ j : Row, |coeff 2146 j|) ≤ 8/10^11 :=
  close_row 2146 (p:=r2146Packed) (d:=r2146Den) (b:=369) r2146Bits r2146Scale (by decide) r2146S0N2708
#print axioms r2146
end HopfSpec.MixedReport.FrozenRows.RowBatch
