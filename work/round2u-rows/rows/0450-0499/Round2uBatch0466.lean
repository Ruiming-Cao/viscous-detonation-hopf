import Round2uBatch0466P0
import Round2uBatch0466P1
import Round2uBatch0466P2
import Round2uBatch0466P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0466S0N1536 : Budget r0466Packed 466 r0466Den 0 1536 3368 := @join r0466Packed 466 r0466Den 0 768 768 942 2426 r0466Part0 r0466Part1
private theorem r0466S1536N1172 : Budget r0466Packed 466 r0466Den 1536 1172 2353 := @join r0466Packed 466 r0466Den 1536 768 404 2327 26 r0466Part2 r0466Part3
private theorem r0466S0N2708 : Budget r0466Packed 466 r0466Den 0 2708 5721 := @join r0466Packed 466 r0466Den 0 1536 1172 3368 2353 r0466S0N1536 r0466S1536N1172
theorem r0466 : (∑ j : Row, |coeff 466 j|) ≤ 8/10^11 :=
  close_row 466 (p:=r0466Packed) (d:=r0466Den) (b:=5721) r0466Bits r0466Scale (by decide) r0466S0N2708
#print axioms r0466
end HopfSpec.MixedReport.FrozenRows.RowBatch
