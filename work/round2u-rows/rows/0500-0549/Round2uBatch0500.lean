import Round2uBatch0500P0
import Round2uBatch0500P1
import Round2uBatch0500P2
import Round2uBatch0500P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0500S0N1536 : Budget r0500Packed 500 r0500Den 0 1536 808 := @join r0500Packed 500 r0500Den 0 768 768 225 583 r0500Part0 r0500Part1
private theorem r0500S1536N1172 : Budget r0500Packed 500 r0500Den 1536 1172 627 := @join r0500Packed 500 r0500Den 1536 768 404 602 25 r0500Part2 r0500Part3
private theorem r0500S0N2708 : Budget r0500Packed 500 r0500Den 0 2708 1435 := @join r0500Packed 500 r0500Den 0 1536 1172 808 627 r0500S0N1536 r0500S1536N1172
theorem r0500 : (∑ j : Row, |coeff 500 j|) ≤ 8/10^11 :=
  close_row 500 (p:=r0500Packed) (d:=r0500Den) (b:=1435) r0500Bits r0500Scale (by decide) r0500S0N2708
#print axioms r0500
end HopfSpec.MixedReport.FrozenRows.RowBatch
