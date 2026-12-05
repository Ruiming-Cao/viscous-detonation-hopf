import Round2uBatch2666P0
import Round2uBatch2666P1
import Round2uBatch2666P2
import Round2uBatch2666P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2666S0N1536 : Budget r2666Packed 2666 r2666Den 0 1536 96 := @join r2666Packed 2666 r2666Den 0 768 768 48 48 r2666Part0 r2666Part1
private theorem r2666S1536N1172 : Budget r2666Packed 2666 r2666Den 1536 1172 2510 := @join r2666Packed 2666 r2666Den 1536 768 404 48 2462 r2666Part2 r2666Part3
private theorem r2666S0N2708 : Budget r2666Packed 2666 r2666Den 0 2708 2606 := @join r2666Packed 2666 r2666Den 0 1536 1172 96 2510 r2666S0N1536 r2666S1536N1172
theorem r2666 : (∑ j : Row, |coeff 2666 j|) ≤ 8/10^11 :=
  close_row 2666 (p:=r2666Packed) (d:=r2666Den) (b:=2606) r2666Bits r2666Scale (by decide) r2666S0N2708
#print axioms r2666
end HopfSpec.MixedReport.FrozenRows.RowBatch
