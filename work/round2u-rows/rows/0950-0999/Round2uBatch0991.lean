import Round2uBatch0991P0
import Round2uBatch0991P1
import Round2uBatch0991P2
import Round2uBatch0991P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0991S0N1536 : Budget r0991Packed 991 r0991Den 0 1536 665 := @join r0991Packed 991 r0991Den 0 768 768 48 617 r0991Part0 r0991Part1
private theorem r0991S1536N1172 : Budget r0991Packed 991 r0991Den 1536 1172 807 := @join r0991Packed 991 r0991Den 1536 768 404 782 25 r0991Part2 r0991Part3
private theorem r0991S0N2708 : Budget r0991Packed 991 r0991Den 0 2708 1472 := @join r0991Packed 991 r0991Den 0 1536 1172 665 807 r0991S0N1536 r0991S1536N1172
theorem r0991 : (∑ j : Row, |coeff 991 j|) ≤ 8/10^11 :=
  close_row 991 (p:=r0991Packed) (d:=r0991Den) (b:=1472) r0991Bits r0991Scale (by decide) r0991S0N2708
#print axioms r0991
end HopfSpec.MixedReport.FrozenRows.RowBatch
