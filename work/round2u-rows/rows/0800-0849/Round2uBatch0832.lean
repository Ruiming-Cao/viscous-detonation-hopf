import Round2uBatch0832P0
import Round2uBatch0832P1
import Round2uBatch0832P2
import Round2uBatch0832P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0832S0N1536 : Budget r0832Packed 832 r0832Den 0 1536 584 := @join r0832Packed 832 r0832Den 0 768 768 48 536 r0832Part0 r0832Part1
private theorem r0832S1536N1172 : Budget r0832Packed 832 r0832Den 1536 1172 631 := @join r0832Packed 832 r0832Den 1536 768 404 606 25 r0832Part2 r0832Part3
private theorem r0832S0N2708 : Budget r0832Packed 832 r0832Den 0 2708 1215 := @join r0832Packed 832 r0832Den 0 1536 1172 584 631 r0832S0N1536 r0832S1536N1172
theorem r0832 : (∑ j : Row, |coeff 832 j|) ≤ 8/10^11 :=
  close_row 832 (p:=r0832Packed) (d:=r0832Den) (b:=1215) r0832Bits r0832Scale (by decide) r0832S0N2708
#print axioms r0832
end HopfSpec.MixedReport.FrozenRows.RowBatch
