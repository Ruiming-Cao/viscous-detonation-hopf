import Round2uBatch0291P0
import Round2uBatch0291P1
import Round2uBatch0291P2
import Round2uBatch0291P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0291S0N1536 : Budget r0291Packed 291 r0291Den 0 1536 1303 := @join r0291Packed 291 r0291Den 0 768 768 520 783 r0291Part0 r0291Part1
private theorem r0291S1536N1172 : Budget r0291Packed 291 r0291Den 1536 1172 854 := @join r0291Packed 291 r0291Den 1536 768 404 829 25 r0291Part2 r0291Part3
private theorem r0291S0N2708 : Budget r0291Packed 291 r0291Den 0 2708 2157 := @join r0291Packed 291 r0291Den 0 1536 1172 1303 854 r0291S0N1536 r0291S1536N1172
theorem r0291 : (∑ j : Row, |coeff 291 j|) ≤ 8/10^11 :=
  close_row 291 (p:=r0291Packed) (d:=r0291Den) (b:=2157) r0291Bits r0291Scale (by decide) r0291S0N2708
#print axioms r0291
end HopfSpec.MixedReport.FrozenRows.RowBatch
