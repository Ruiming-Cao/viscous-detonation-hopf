import Round2uBatch2584P0
import Round2uBatch2584P1
import Round2uBatch2584P2
import Round2uBatch2584P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2584S0N1536 : Budget r2584Packed 2584 r2584Den 0 1536 96 := @join r2584Packed 2584 r2584Den 0 768 768 48 48 r2584Part0 r2584Part1
private theorem r2584S1536N1172 : Budget r2584Packed 2584 r2584Den 1536 1172 684 := @join r2584Packed 2584 r2584Den 1536 768 404 48 636 r2584Part2 r2584Part3
private theorem r2584S0N2708 : Budget r2584Packed 2584 r2584Den 0 2708 780 := @join r2584Packed 2584 r2584Den 0 1536 1172 96 684 r2584S0N1536 r2584S1536N1172
theorem r2584 : (∑ j : Row, |coeff 2584 j|) ≤ 8/10^11 :=
  close_row 2584 (p:=r2584Packed) (d:=r2584Den) (b:=780) r2584Bits r2584Scale (by decide) r2584S0N2708
#print axioms r2584
end HopfSpec.MixedReport.FrozenRows.RowBatch
