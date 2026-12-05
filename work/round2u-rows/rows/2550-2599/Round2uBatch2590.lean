import Round2uBatch2590P0
import Round2uBatch2590P1
import Round2uBatch2590P2
import Round2uBatch2590P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2590S0N1536 : Budget r2590Packed 2590 r2590Den 0 1536 96 := @join r2590Packed 2590 r2590Den 0 768 768 48 48 r2590Part0 r2590Part1
private theorem r2590S1536N1172 : Budget r2590Packed 2590 r2590Den 1536 1172 4272 := @join r2590Packed 2590 r2590Den 1536 768 404 48 4224 r2590Part2 r2590Part3
private theorem r2590S0N2708 : Budget r2590Packed 2590 r2590Den 0 2708 4368 := @join r2590Packed 2590 r2590Den 0 1536 1172 96 4272 r2590S0N1536 r2590S1536N1172
theorem r2590 : (∑ j : Row, |coeff 2590 j|) ≤ 8/10^11 :=
  close_row 2590 (p:=r2590Packed) (d:=r2590Den) (b:=4368) r2590Bits r2590Scale (by decide) r2590S0N2708
#print axioms r2590
end HopfSpec.MixedReport.FrozenRows.RowBatch
