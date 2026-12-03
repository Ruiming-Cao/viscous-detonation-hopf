import Round2uBatch0639P0
import Round2uBatch0639P1
import Round2uBatch0639P2
import Round2uBatch0639P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0639S0N1536 : Budget r0639Packed 639 r0639Den 0 1536 943 := @join r0639Packed 639 r0639Den 0 768 768 203 740 r0639Part0 r0639Part1
private theorem r0639S1536N1172 : Budget r0639Packed 639 r0639Den 1536 1172 795 := @join r0639Packed 639 r0639Den 1536 768 404 770 25 r0639Part2 r0639Part3
private theorem r0639S0N2708 : Budget r0639Packed 639 r0639Den 0 2708 1738 := @join r0639Packed 639 r0639Den 0 1536 1172 943 795 r0639S0N1536 r0639S1536N1172
theorem r0639 : (∑ j : Row, |coeff 639 j|) ≤ 8/10^11 :=
  close_row 639 (p:=r0639Packed) (d:=r0639Den) (b:=1738) r0639Bits r0639Scale (by decide) r0639S0N2708
#print axioms r0639
end HopfSpec.MixedReport.FrozenRows.RowBatch
