import Round2uBatch0872P0
import Round2uBatch0872P1
import Round2uBatch0872P2
import Round2uBatch0872P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0872S0N1536 : Budget r0872Packed 872 r0872Den 0 1536 562 := @join r0872Packed 872 r0872Den 0 768 768 48 514 r0872Part0 r0872Part1
private theorem r0872S1536N1172 : Budget r0872Packed 872 r0872Den 1536 1172 583 := @join r0872Packed 872 r0872Den 1536 768 404 558 25 r0872Part2 r0872Part3
private theorem r0872S0N2708 : Budget r0872Packed 872 r0872Den 0 2708 1145 := @join r0872Packed 872 r0872Den 0 1536 1172 562 583 r0872S0N1536 r0872S1536N1172
theorem r0872 : (∑ j : Row, |coeff 872 j|) ≤ 8/10^11 :=
  close_row 872 (p:=r0872Packed) (d:=r0872Den) (b:=1145) r0872Bits r0872Scale (by decide) r0872S0N2708
#print axioms r0872
end HopfSpec.MixedReport.FrozenRows.RowBatch
