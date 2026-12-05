import Round2uBatch2434P0
import Round2uBatch2434P1
import Round2uBatch2434P2
import Round2uBatch2434P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2434S0N1536 : Budget r2434Packed 2434 r2434Den 0 1536 96 := @join r2434Packed 2434 r2434Den 0 768 768 48 48 r2434Part0 r2434Part1
private theorem r2434S1536N1172 : Budget r2434Packed 2434 r2434Den 1536 1172 3392 := @join r2434Packed 2434 r2434Den 1536 768 404 48 3344 r2434Part2 r2434Part3
private theorem r2434S0N2708 : Budget r2434Packed 2434 r2434Den 0 2708 3488 := @join r2434Packed 2434 r2434Den 0 1536 1172 96 3392 r2434S0N1536 r2434S1536N1172
theorem r2434 : (∑ j : Row, |coeff 2434 j|) ≤ 8/10^11 :=
  close_row 2434 (p:=r2434Packed) (d:=r2434Den) (b:=3488) r2434Bits r2434Scale (by decide) r2434S0N2708
#print axioms r2434
end HopfSpec.MixedReport.FrozenRows.RowBatch
