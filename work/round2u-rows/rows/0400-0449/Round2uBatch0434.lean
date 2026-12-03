import Round2uBatch0434P0
import Round2uBatch0434P1
import Round2uBatch0434P2
import Round2uBatch0434P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0434S0N1536 : Budget r0434Packed 434 r0434Den 0 1536 3419 := @join r0434Packed 434 r0434Den 0 768 768 1059 2360 r0434Part0 r0434Part1
private theorem r0434S1536N1172 : Budget r0434Packed 434 r0434Den 1536 1172 2223 := @join r0434Packed 434 r0434Den 1536 768 404 2197 26 r0434Part2 r0434Part3
private theorem r0434S0N2708 : Budget r0434Packed 434 r0434Den 0 2708 5642 := @join r0434Packed 434 r0434Den 0 1536 1172 3419 2223 r0434S0N1536 r0434S1536N1172
theorem r0434 : (∑ j : Row, |coeff 434 j|) ≤ 8/10^11 :=
  close_row 434 (p:=r0434Packed) (d:=r0434Den) (b:=5642) r0434Bits r0434Scale (by decide) r0434S0N2708
#print axioms r0434
end HopfSpec.MixedReport.FrozenRows.RowBatch
