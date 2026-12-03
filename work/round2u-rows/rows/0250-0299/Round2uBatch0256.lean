import Round2uBatch0256P0
import Round2uBatch0256P1
import Round2uBatch0256P2
import Round2uBatch0256P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0256S0N1536 : Budget r0256Packed 256 r0256Den 0 1536 940 := @join r0256Packed 256 r0256Den 0 768 768 383 557 r0256Part0 r0256Part1
private theorem r0256S1536N1172 : Budget r0256Packed 256 r0256Den 1536 1172 587 := @join r0256Packed 256 r0256Den 1536 768 404 562 25 r0256Part2 r0256Part3
private theorem r0256S0N2708 : Budget r0256Packed 256 r0256Den 0 2708 1527 := @join r0256Packed 256 r0256Den 0 1536 1172 940 587 r0256S0N1536 r0256S1536N1172
theorem r0256 : (∑ j : Row, |coeff 256 j|) ≤ 8/10^11 :=
  close_row 256 (p:=r0256Packed) (d:=r0256Den) (b:=1527) r0256Bits r0256Scale (by decide) r0256S0N2708
#print axioms r0256
end HopfSpec.MixedReport.FrozenRows.RowBatch
