import Round2uBatch0992P0
import Round2uBatch0992P1
import Round2uBatch0992P2
import Round2uBatch0992P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0992S0N1536 : Budget r0992Packed 992 r0992Den 0 1536 490 := @join r0992Packed 992 r0992Den 0 768 768 48 442 r0992Part0 r0992Part1
private theorem r0992S1536N1172 : Budget r0992Packed 992 r0992Den 1536 1172 580 := @join r0992Packed 992 r0992Den 1536 768 404 555 25 r0992Part2 r0992Part3
private theorem r0992S0N2708 : Budget r0992Packed 992 r0992Den 0 2708 1070 := @join r0992Packed 992 r0992Den 0 1536 1172 490 580 r0992S0N1536 r0992S1536N1172
theorem r0992 : (∑ j : Row, |coeff 992 j|) ≤ 8/10^11 :=
  close_row 992 (p:=r0992Packed) (d:=r0992Den) (b:=1070) r0992Bits r0992Scale (by decide) r0992S0N2708
#print axioms r0992
end HopfSpec.MixedReport.FrozenRows.RowBatch
