import Round2uBatch0664P0
import Round2uBatch0664P1
import Round2uBatch0664P2
import Round2uBatch0664P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0664S0N1536 : Budget r0664Packed 664 r0664Den 0 1536 717 := @join r0664Packed 664 r0664Den 0 768 768 122 595 r0664Part0 r0664Part1
private theorem r0664S1536N1172 : Budget r0664Packed 664 r0664Den 1536 1172 631 := @join r0664Packed 664 r0664Den 1536 768 404 606 25 r0664Part2 r0664Part3
private theorem r0664S0N2708 : Budget r0664Packed 664 r0664Den 0 2708 1348 := @join r0664Packed 664 r0664Den 0 1536 1172 717 631 r0664S0N1536 r0664S1536N1172
theorem r0664 : (∑ j : Row, |coeff 664 j|) ≤ 8/10^11 :=
  close_row 664 (p:=r0664Packed) (d:=r0664Den) (b:=1348) r0664Bits r0664Scale (by decide) r0664S0N2708
#print axioms r0664
end HopfSpec.MixedReport.FrozenRows.RowBatch
