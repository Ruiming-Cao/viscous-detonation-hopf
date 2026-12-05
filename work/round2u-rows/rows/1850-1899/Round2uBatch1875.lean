import Round2uBatch1875P0
import Round2uBatch1875P1
import Round2uBatch1875P2
import Round2uBatch1875P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1875S0N1536 : Budget r1875Packed 1875 r1875Den 0 1536 96 := @join r1875Packed 1875 r1875Den 0 768 768 48 48 r1875Part0 r1875Part1
private theorem r1875S1536N1172 : Budget r1875Packed 1875 r1875Den 1536 1172 457 := @join r1875Packed 1875 r1875Den 1536 768 404 432 25 r1875Part2 r1875Part3
private theorem r1875S0N2708 : Budget r1875Packed 1875 r1875Den 0 2708 553 := @join r1875Packed 1875 r1875Den 0 1536 1172 96 457 r1875S0N1536 r1875S1536N1172
theorem r1875 : (∑ j : Row, |coeff 1875 j|) ≤ 8/10^11 :=
  close_row 1875 (p:=r1875Packed) (d:=r1875Den) (b:=553) r1875Bits r1875Scale (by decide) r1875S0N2708
#print axioms r1875
end HopfSpec.MixedReport.FrozenRows.RowBatch
