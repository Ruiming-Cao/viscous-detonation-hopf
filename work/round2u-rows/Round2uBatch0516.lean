import Round2uBatch0516P0
import Round2uBatch0516P1
import Round2uBatch0516P2
import Round2uBatch0516P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0516S0N1536 : Budget r0516Packed 516 r0516Den 0 1536 757 := @join r0516Packed 516 r0516Den 0 768 768 216 541 r0516Part0 r0516Part1
private theorem r0516S1536N1172 : Budget r0516Packed 516 r0516Den 1536 1172 611 := @join r0516Packed 516 r0516Den 1536 768 404 586 25 r0516Part2 r0516Part3
private theorem r0516S0N2708 : Budget r0516Packed 516 r0516Den 0 2708 1368 := @join r0516Packed 516 r0516Den 0 1536 1172 757 611 r0516S0N1536 r0516S1536N1172
theorem r0516 : (∑ j : Row, |coeff 516 j|) ≤ 8/10^11 :=
  close_row 516 (p:=r0516Packed) (d:=r0516Den) (b:=1368) r0516Bits r0516Scale (by decide) r0516S0N2708
#print axioms r0516
end HopfSpec.MixedReport.FrozenRows.RowBatch
