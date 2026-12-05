import Round2uBatch0875P0
import Round2uBatch0875P1
import Round2uBatch0875P2
import Round2uBatch0875P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0875S0N1536 : Budget r0875Packed 875 r0875Den 0 1536 741 := @join r0875Packed 875 r0875Den 0 768 768 48 693 r0875Part0 r0875Part1
private theorem r0875S1536N1172 : Budget r0875Packed 875 r0875Den 1536 1172 800 := @join r0875Packed 875 r0875Den 1536 768 404 775 25 r0875Part2 r0875Part3
private theorem r0875S0N2708 : Budget r0875Packed 875 r0875Den 0 2708 1541 := @join r0875Packed 875 r0875Den 0 1536 1172 741 800 r0875S0N1536 r0875S1536N1172
theorem r0875 : (∑ j : Row, |coeff 875 j|) ≤ 8/10^11 :=
  close_row 875 (p:=r0875Packed) (d:=r0875Den) (b:=1541) r0875Bits r0875Scale (by decide) r0875S0N2708
#print axioms r0875
end HopfSpec.MixedReport.FrozenRows.RowBatch
