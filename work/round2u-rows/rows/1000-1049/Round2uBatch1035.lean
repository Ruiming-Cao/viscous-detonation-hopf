import Round2uBatch1035P0
import Round2uBatch1035P1
import Round2uBatch1035P2
import Round2uBatch1035P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1035S0N1536 : Budget r1035Packed 1035 r1035Den 0 1536 624 := @join r1035Packed 1035 r1035Den 0 768 768 48 576 r1035Part0 r1035Part1
private theorem r1035S1536N1172 : Budget r1035Packed 1035 r1035Den 1536 1172 787 := @join r1035Packed 1035 r1035Den 1536 768 404 762 25 r1035Part2 r1035Part3
private theorem r1035S0N2708 : Budget r1035Packed 1035 r1035Den 0 2708 1411 := @join r1035Packed 1035 r1035Den 0 1536 1172 624 787 r1035S0N1536 r1035S1536N1172
theorem r1035 : (∑ j : Row, |coeff 1035 j|) ≤ 8/10^11 :=
  close_row 1035 (p:=r1035Packed) (d:=r1035Den) (b:=1411) r1035Bits r1035Scale (by decide) r1035S0N2708
#print axioms r1035
end HopfSpec.MixedReport.FrozenRows.RowBatch
