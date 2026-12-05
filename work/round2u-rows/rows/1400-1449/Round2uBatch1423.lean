import Round2uBatch1423P0
import Round2uBatch1423P1
import Round2uBatch1423P2
import Round2uBatch1423P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1423S0N1536 : Budget r1423Packed 1423 r1423Den 0 1536 254 := @join r1423Packed 1423 r1423Den 0 768 768 48 206 r1423Part0 r1423Part1
private theorem r1423S1536N1172 : Budget r1423Packed 1423 r1423Den 1536 1172 833 := @join r1423Packed 1423 r1423Den 1536 768 404 808 25 r1423Part2 r1423Part3
private theorem r1423S0N2708 : Budget r1423Packed 1423 r1423Den 0 2708 1087 := @join r1423Packed 1423 r1423Den 0 1536 1172 254 833 r1423S0N1536 r1423S1536N1172
theorem r1423 : (∑ j : Row, |coeff 1423 j|) ≤ 8/10^11 :=
  close_row 1423 (p:=r1423Packed) (d:=r1423Den) (b:=1087) r1423Bits r1423Scale (by decide) r1423S0N2708
#print axioms r1423
end HopfSpec.MixedReport.FrozenRows.RowBatch
