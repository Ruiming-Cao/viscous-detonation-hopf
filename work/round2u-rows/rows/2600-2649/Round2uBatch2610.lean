import Round2uBatch2610P0
import Round2uBatch2610P1
import Round2uBatch2610P2
import Round2uBatch2610P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2610S0N1536 : Budget r2610Packed 2610 r2610Den 0 1536 96 := @join r2610Packed 2610 r2610Den 0 768 768 48 48 r2610Part0 r2610Part1
private theorem r2610S1536N1172 : Budget r2610Packed 2610 r2610Den 1536 1172 3497 := @join r2610Packed 2610 r2610Den 1536 768 404 48 3449 r2610Part2 r2610Part3
private theorem r2610S0N2708 : Budget r2610Packed 2610 r2610Den 0 2708 3593 := @join r2610Packed 2610 r2610Den 0 1536 1172 96 3497 r2610S0N1536 r2610S1536N1172
theorem r2610 : (∑ j : Row, |coeff 2610 j|) ≤ 8/10^11 :=
  close_row 2610 (p:=r2610Packed) (d:=r2610Den) (b:=3593) r2610Bits r2610Scale (by decide) r2610S0N2708
#print axioms r2610
end HopfSpec.MixedReport.FrozenRows.RowBatch
