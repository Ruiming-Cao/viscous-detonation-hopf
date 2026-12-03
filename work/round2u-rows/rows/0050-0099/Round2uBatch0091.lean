import Round2uBatch0091P0
import Round2uBatch0091P1
import Round2uBatch0091P2
import Round2uBatch0091P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0091S0N1536 : Budget r0091Packed 91 r0091Den 0 1536 1459 := @join r0091Packed 91 r0091Den 0 768 768 685 774 r0091Part0 r0091Part1
private theorem r0091S1536N1172 : Budget r0091Packed 91 r0091Den 1536 1172 798 := @join r0091Packed 91 r0091Den 1536 768 404 773 25 r0091Part2 r0091Part3
private theorem r0091S0N2708 : Budget r0091Packed 91 r0091Den 0 2708 2257 := @join r0091Packed 91 r0091Den 0 1536 1172 1459 798 r0091S0N1536 r0091S1536N1172
theorem r0091 : (∑ j : Row, |coeff 91 j|) ≤ 8/10^11 :=
  close_row 91 (p:=r0091Packed) (d:=r0091Den) (b:=2257) r0091Bits r0091Scale (by decide) r0091S0N2708
#print axioms r0091
end HopfSpec.MixedReport.FrozenRows.RowBatch
