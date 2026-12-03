import Round2uBatch0371P0
import Round2uBatch0371P1
import Round2uBatch0371P2
import Round2uBatch0371P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0371S0N1536 : Budget r0371Packed 371 r0371Den 0 1536 1203 := @join r0371Packed 371 r0371Den 0 768 768 444 759 r0371Part0 r0371Part1
private theorem r0371S1536N1172 : Budget r0371Packed 371 r0371Den 1536 1172 809 := @join r0371Packed 371 r0371Den 1536 768 404 784 25 r0371Part2 r0371Part3
private theorem r0371S0N2708 : Budget r0371Packed 371 r0371Den 0 2708 2012 := @join r0371Packed 371 r0371Den 0 1536 1172 1203 809 r0371S0N1536 r0371S1536N1172
theorem r0371 : (∑ j : Row, |coeff 371 j|) ≤ 8/10^11 :=
  close_row 371 (p:=r0371Packed) (d:=r0371Den) (b:=2012) r0371Bits r0371Scale (by decide) r0371S0N2708
#print axioms r0371
end HopfSpec.MixedReport.FrozenRows.RowBatch
