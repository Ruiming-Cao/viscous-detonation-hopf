import Round2uBatch1116P0
import Round2uBatch1116P1
import Round2uBatch1116P2
import Round2uBatch1116P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1116S0N1536 : Budget r1116Packed 1116 r1116Den 0 1536 404 := @join r1116Packed 1116 r1116Den 0 768 768 48 356 r1116Part0 r1116Part1
private theorem r1116S1536N1172 : Budget r1116Packed 1116 r1116Den 1536 1172 611 := @join r1116Packed 1116 r1116Den 1536 768 404 586 25 r1116Part2 r1116Part3
private theorem r1116S0N2708 : Budget r1116Packed 1116 r1116Den 0 2708 1015 := @join r1116Packed 1116 r1116Den 0 1536 1172 404 611 r1116S0N1536 r1116S1536N1172
theorem r1116 : (∑ j : Row, |coeff 1116 j|) ≤ 8/10^11 :=
  close_row 1116 (p:=r1116Packed) (d:=r1116Den) (b:=1015) r1116Bits r1116Scale (by decide) r1116S0N2708
#print axioms r1116
end HopfSpec.MixedReport.FrozenRows.RowBatch
