import Round2uBatch1879P0
import Round2uBatch1879P1
import Round2uBatch1879P2
import Round2uBatch1879P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1879S0N1536 : Budget r1879Packed 1879 r1879Den 0 1536 96 := @join r1879Packed 1879 r1879Den 0 768 768 48 48 r1879Part0 r1879Part1
private theorem r1879S1536N1172 : Budget r1879Packed 1879 r1879Den 1536 1172 448 := @join r1879Packed 1879 r1879Den 1536 768 404 423 25 r1879Part2 r1879Part3
private theorem r1879S0N2708 : Budget r1879Packed 1879 r1879Den 0 2708 544 := @join r1879Packed 1879 r1879Den 0 1536 1172 96 448 r1879S0N1536 r1879S1536N1172
theorem r1879 : (∑ j : Row, |coeff 1879 j|) ≤ 8/10^11 :=
  close_row 1879 (p:=r1879Packed) (d:=r1879Den) (b:=544) r1879Bits r1879Scale (by decide) r1879S0N2708
#print axioms r1879
end HopfSpec.MixedReport.FrozenRows.RowBatch
