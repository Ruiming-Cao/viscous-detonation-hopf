import Round2uBatch2561P0
import Round2uBatch2561P1
import Round2uBatch2561P2
import Round2uBatch2561P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2561S0N1536 : Budget r2561Packed 2561 r2561Den 0 1536 96 := @join r2561Packed 2561 r2561Den 0 768 768 48 48 r2561Part0 r2561Part1
private theorem r2561S1536N1172 : Budget r2561Packed 2561 r2561Den 1536 1172 2573 := @join r2561Packed 2561 r2561Den 1536 768 404 48 2525 r2561Part2 r2561Part3
private theorem r2561S0N2708 : Budget r2561Packed 2561 r2561Den 0 2708 2669 := @join r2561Packed 2561 r2561Den 0 1536 1172 96 2573 r2561S0N1536 r2561S1536N1172
theorem r2561 : (∑ j : Row, |coeff 2561 j|) ≤ 8/10^11 :=
  close_row 2561 (p:=r2561Packed) (d:=r2561Den) (b:=2669) r2561Bits r2561Scale (by decide) r2561S0N2708
#print axioms r2561
end HopfSpec.MixedReport.FrozenRows.RowBatch
