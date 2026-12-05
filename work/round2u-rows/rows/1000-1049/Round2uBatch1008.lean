import Round2uBatch1008P0
import Round2uBatch1008P1
import Round2uBatch1008P2
import Round2uBatch1008P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1008S0N1536 : Budget r1008Packed 1008 r1008Den 0 1536 501 := @join r1008Packed 1008 r1008Den 0 768 768 48 453 r1008Part0 r1008Part1
private theorem r1008S1536N1172 : Budget r1008Packed 1008 r1008Den 1536 1172 643 := @join r1008Packed 1008 r1008Den 1536 768 404 618 25 r1008Part2 r1008Part3
private theorem r1008S0N2708 : Budget r1008Packed 1008 r1008Den 0 2708 1144 := @join r1008Packed 1008 r1008Den 0 1536 1172 501 643 r1008S0N1536 r1008S1536N1172
theorem r1008 : (∑ j : Row, |coeff 1008 j|) ≤ 8/10^11 :=
  close_row 1008 (p:=r1008Packed) (d:=r1008Den) (b:=1144) r1008Bits r1008Scale (by decide) r1008S0N2708
#print axioms r1008
end HopfSpec.MixedReport.FrozenRows.RowBatch
