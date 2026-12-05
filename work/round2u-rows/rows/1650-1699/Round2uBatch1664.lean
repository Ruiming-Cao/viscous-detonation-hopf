import Round2uBatch1664P0
import Round2uBatch1664P1
import Round2uBatch1664P2
import Round2uBatch1664P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1664S0N1536 : Budget r1664Packed 1664 r1664Den 0 1536 96 := @join r1664Packed 1664 r1664Den 0 768 768 48 48 r1664Part0 r1664Part1
private theorem r1664S1536N1172 : Budget r1664Packed 1664 r1664Den 1536 1172 507 := @join r1664Packed 1664 r1664Den 1536 768 404 482 25 r1664Part2 r1664Part3
private theorem r1664S0N2708 : Budget r1664Packed 1664 r1664Den 0 2708 603 := @join r1664Packed 1664 r1664Den 0 1536 1172 96 507 r1664S0N1536 r1664S1536N1172
theorem r1664 : (∑ j : Row, |coeff 1664 j|) ≤ 8/10^11 :=
  close_row 1664 (p:=r1664Packed) (d:=r1664Den) (b:=603) r1664Bits r1664Scale (by decide) r1664S0N2708
#print axioms r1664
end HopfSpec.MixedReport.FrozenRows.RowBatch
