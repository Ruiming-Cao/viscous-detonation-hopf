import Round2uBatch2494P0
import Round2uBatch2494P1
import Round2uBatch2494P2
import Round2uBatch2494P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2494S0N1536 : Budget r2494Packed 2494 r2494Den 0 1536 96 := @join r2494Packed 2494 r2494Den 0 768 768 48 48 r2494Part0 r2494Part1
private theorem r2494S1536N1172 : Budget r2494Packed 2494 r2494Den 1536 1172 6638 := @join r2494Packed 2494 r2494Den 1536 768 404 48 6590 r2494Part2 r2494Part3
private theorem r2494S0N2708 : Budget r2494Packed 2494 r2494Den 0 2708 6734 := @join r2494Packed 2494 r2494Den 0 1536 1172 96 6638 r2494S0N1536 r2494S1536N1172
theorem r2494 : (∑ j : Row, |coeff 2494 j|) ≤ 8/10^11 :=
  close_row 2494 (p:=r2494Packed) (d:=r2494Den) (b:=6734) r2494Bits r2494Scale (by decide) r2494S0N2708
#print axioms r2494
end HopfSpec.MixedReport.FrozenRows.RowBatch
