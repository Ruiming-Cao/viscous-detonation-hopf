import Round2uBatch2317P0
import Round2uBatch2317P1
import Round2uBatch2317P2
import Round2uBatch2317P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2317S0N1536 : Budget r2317Packed 2317 r2317Den 0 1536 96 := @join r2317Packed 2317 r2317Den 0 768 768 48 48 r2317Part0 r2317Part1
private theorem r2317S1536N1172 : Budget r2317Packed 2317 r2317Den 1536 1172 270 := @join r2317Packed 2317 r2317Den 1536 768 404 49 221 r2317Part2 r2317Part3
private theorem r2317S0N2708 : Budget r2317Packed 2317 r2317Den 0 2708 366 := @join r2317Packed 2317 r2317Den 0 1536 1172 96 270 r2317S0N1536 r2317S1536N1172
theorem r2317 : (∑ j : Row, |coeff 2317 j|) ≤ 8/10^11 :=
  close_row 2317 (p:=r2317Packed) (d:=r2317Den) (b:=366) r2317Bits r2317Scale (by decide) r2317S0N2708
#print axioms r2317
end HopfSpec.MixedReport.FrozenRows.RowBatch
