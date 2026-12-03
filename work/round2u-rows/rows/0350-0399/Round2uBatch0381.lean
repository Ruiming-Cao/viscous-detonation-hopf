import Round2uBatch0381P0
import Round2uBatch0381P1
import Round2uBatch0381P2
import Round2uBatch0381P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0381S0N1536 : Budget r0381Packed 381 r0381Den 0 1536 1981 := @join r0381Packed 381 r0381Den 0 768 768 680 1301 r0381Part0 r0381Part1
private theorem r0381S1536N1172 : Budget r0381Packed 381 r0381Den 1536 1172 1427 := @join r0381Packed 381 r0381Den 1536 768 404 1402 25 r0381Part2 r0381Part3
private theorem r0381S0N2708 : Budget r0381Packed 381 r0381Den 0 2708 3408 := @join r0381Packed 381 r0381Den 0 1536 1172 1981 1427 r0381S0N1536 r0381S1536N1172
theorem r0381 : (∑ j : Row, |coeff 381 j|) ≤ 8/10^11 :=
  close_row 381 (p:=r0381Packed) (d:=r0381Den) (b:=3408) r0381Bits r0381Scale (by decide) r0381S0N2708
#print axioms r0381
end HopfSpec.MixedReport.FrozenRows.RowBatch
