import Round2uBatch2441P0
import Round2uBatch2441P1
import Round2uBatch2441P2
import Round2uBatch2441P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2441S0N1536 : Budget r2441Packed 2441 r2441Den 0 1536 96 := @join r2441Packed 2441 r2441Den 0 768 768 48 48 r2441Part0 r2441Part1
private theorem r2441S1536N1172 : Budget r2441Packed 2441 r2441Den 1536 1172 2125 := @join r2441Packed 2441 r2441Den 1536 768 404 48 2077 r2441Part2 r2441Part3
private theorem r2441S0N2708 : Budget r2441Packed 2441 r2441Den 0 2708 2221 := @join r2441Packed 2441 r2441Den 0 1536 1172 96 2125 r2441S0N1536 r2441S1536N1172
theorem r2441 : (∑ j : Row, |coeff 2441 j|) ≤ 8/10^11 :=
  close_row 2441 (p:=r2441Packed) (d:=r2441Den) (b:=2221) r2441Bits r2441Scale (by decide) r2441S0N2708
#print axioms r2441
end HopfSpec.MixedReport.FrozenRows.RowBatch
