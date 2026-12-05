import Round2uBatch1551P0
import Round2uBatch1551P1
import Round2uBatch1551P2
import Round2uBatch1551P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1551S0N1536 : Budget r1551Packed 1551 r1551Den 0 1536 102 := @join r1551Packed 1551 r1551Den 0 768 768 48 54 r1551Part0 r1551Part1
private theorem r1551S1536N1172 : Budget r1551Packed 1551 r1551Den 1536 1172 845 := @join r1551Packed 1551 r1551Den 1536 768 404 820 25 r1551Part2 r1551Part3
private theorem r1551S0N2708 : Budget r1551Packed 1551 r1551Den 0 2708 947 := @join r1551Packed 1551 r1551Den 0 1536 1172 102 845 r1551S0N1536 r1551S1536N1172
theorem r1551 : (∑ j : Row, |coeff 1551 j|) ≤ 8/10^11 :=
  close_row 1551 (p:=r1551Packed) (d:=r1551Den) (b:=947) r1551Bits r1551Scale (by decide) r1551S0N2708
#print axioms r1551
end HopfSpec.MixedReport.FrozenRows.RowBatch
