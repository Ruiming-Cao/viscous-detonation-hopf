import Round2uBatch2051P0
import Round2uBatch2051P1
import Round2uBatch2051P2
import Round2uBatch2051P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2051S0N1536 : Budget r2051Packed 2051 r2051Den 0 1536 96 := @join r2051Packed 2051 r2051Den 0 768 768 48 48 r2051Part0 r2051Part1
private theorem r2051S1536N1172 : Budget r2051Packed 2051 r2051Den 1536 1172 272 := @join r2051Packed 2051 r2051Den 1536 768 404 247 25 r2051Part2 r2051Part3
private theorem r2051S0N2708 : Budget r2051Packed 2051 r2051Den 0 2708 368 := @join r2051Packed 2051 r2051Den 0 1536 1172 96 272 r2051S0N1536 r2051S1536N1172
theorem r2051 : (∑ j : Row, |coeff 2051 j|) ≤ 8/10^11 :=
  close_row 2051 (p:=r2051Packed) (d:=r2051Den) (b:=368) r2051Bits r2051Scale (by decide) r2051S0N2708
#print axioms r2051
end HopfSpec.MixedReport.FrozenRows.RowBatch
