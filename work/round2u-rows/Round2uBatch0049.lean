import Round2uBatch0049P0
import Round2uBatch0049P1
import Round2uBatch0049P2
import Round2uBatch0049P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0049S0N1536 : Budget r0049Packed 49 r0049Den 0 1536 2559 := @join r0049Packed 49 r0049Den 0 768 768 1195 1364 r0049Part0 r0049Part1
private theorem r0049S1536N1172 : Budget r0049Packed 49 r0049Den 1536 1172 1521 := @join r0049Packed 49 r0049Den 1536 768 404 1496 25 r0049Part2 r0049Part3
private theorem r0049S0N2708 : Budget r0049Packed 49 r0049Den 0 2708 4080 := @join r0049Packed 49 r0049Den 0 1536 1172 2559 1521 r0049S0N1536 r0049S1536N1172
theorem r0049 : (∑ j : Row, |coeff 49 j|) ≤ 8/10^11 :=
  close_row 49 (p:=r0049Packed) (d:=r0049Den) (b:=4080) r0049Bits r0049Scale (by decide) r0049S0N2708
#print axioms r0049
end HopfSpec.MixedReport.FrozenRows.RowBatch
