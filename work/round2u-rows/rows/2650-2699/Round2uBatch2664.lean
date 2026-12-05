import Round2uBatch2664P0
import Round2uBatch2664P1
import Round2uBatch2664P2
import Round2uBatch2664P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2664S0N1536 : Budget r2664Packed 2664 r2664Den 0 1536 96 := @join r2664Packed 2664 r2664Den 0 768 768 48 48 r2664Part0 r2664Part1
private theorem r2664S1536N1172 : Budget r2664Packed 2664 r2664Den 1536 1172 320 := @join r2664Packed 2664 r2664Den 1536 768 404 48 272 r2664Part2 r2664Part3
private theorem r2664S0N2708 : Budget r2664Packed 2664 r2664Den 0 2708 416 := @join r2664Packed 2664 r2664Den 0 1536 1172 96 320 r2664S0N1536 r2664S1536N1172
theorem r2664 : (∑ j : Row, |coeff 2664 j|) ≤ 8/10^11 :=
  close_row 2664 (p:=r2664Packed) (d:=r2664Den) (b:=416) r2664Bits r2664Scale (by decide) r2664S0N2708
#print axioms r2664
end HopfSpec.MixedReport.FrozenRows.RowBatch
