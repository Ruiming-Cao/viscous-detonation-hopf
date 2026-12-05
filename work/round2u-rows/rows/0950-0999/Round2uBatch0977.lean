import Round2uBatch0977P0
import Round2uBatch0977P1
import Round2uBatch0977P2
import Round2uBatch0977P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0977S0N1536 : Budget r0977Packed 977 r0977Den 0 1536 1163 := @join r0977Packed 977 r0977Den 0 768 768 48 1115 r0977Part0 r0977Part1
private theorem r0977S1536N1172 : Budget r0977Packed 977 r0977Den 1536 1172 1420 := @join r0977Packed 977 r0977Den 1536 768 404 1395 25 r0977Part2 r0977Part3
private theorem r0977S0N2708 : Budget r0977Packed 977 r0977Den 0 2708 2583 := @join r0977Packed 977 r0977Den 0 1536 1172 1163 1420 r0977S0N1536 r0977S1536N1172
theorem r0977 : (∑ j : Row, |coeff 977 j|) ≤ 8/10^11 :=
  close_row 977 (p:=r0977Packed) (d:=r0977Den) (b:=2583) r0977Bits r0977Scale (by decide) r0977S0N2708
#print axioms r0977
end HopfSpec.MixedReport.FrozenRows.RowBatch
