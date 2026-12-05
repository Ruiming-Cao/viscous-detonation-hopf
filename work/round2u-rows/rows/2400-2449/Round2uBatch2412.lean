import Round2uBatch2412P0
import Round2uBatch2412P1
import Round2uBatch2412P2
import Round2uBatch2412P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2412S0N1536 : Budget r2412Packed 2412 r2412Den 0 1536 96 := @join r2412Packed 2412 r2412Den 0 768 768 48 48 r2412Part0 r2412Part1
private theorem r2412S1536N1172 : Budget r2412Packed 2412 r2412Den 1536 1172 682 := @join r2412Packed 2412 r2412Den 1536 768 404 48 634 r2412Part2 r2412Part3
private theorem r2412S0N2708 : Budget r2412Packed 2412 r2412Den 0 2708 778 := @join r2412Packed 2412 r2412Den 0 1536 1172 96 682 r2412S0N1536 r2412S1536N1172
theorem r2412 : (∑ j : Row, |coeff 2412 j|) ≤ 8/10^11 :=
  close_row 2412 (p:=r2412Packed) (d:=r2412Den) (b:=778) r2412Bits r2412Scale (by decide) r2412S0N2708
#print axioms r2412
end HopfSpec.MixedReport.FrozenRows.RowBatch
