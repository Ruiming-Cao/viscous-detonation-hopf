import Round2uBatch0552P0
import Round2uBatch0552P1
import Round2uBatch0552P2
import Round2uBatch0552P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0552S0N1536 : Budget r0552Packed 552 r0552Den 0 1536 772 := @join r0552Packed 552 r0552Den 0 768 768 194 578 r0552Part0 r0552Part1
private theorem r0552S1536N1172 : Budget r0552Packed 552 r0552Den 1536 1172 624 := @join r0552Packed 552 r0552Den 1536 768 404 599 25 r0552Part2 r0552Part3
private theorem r0552S0N2708 : Budget r0552Packed 552 r0552Den 0 2708 1396 := @join r0552Packed 552 r0552Den 0 1536 1172 772 624 r0552S0N1536 r0552S1536N1172
theorem r0552 : (∑ j : Row, |coeff 552 j|) ≤ 8/10^11 :=
  close_row 552 (p:=r0552Packed) (d:=r0552Den) (b:=1396) r0552Bits r0552Scale (by decide) r0552S0N2708
#print axioms r0552
end HopfSpec.MixedReport.FrozenRows.RowBatch
