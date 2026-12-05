import Round2uBatch2682P0
import Round2uBatch2682P1
import Round2uBatch2682P2
import Round2uBatch2682P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2682S0N1536 : Budget r2682Packed 2682 r2682Den 0 1536 96 := @join r2682Packed 2682 r2682Den 0 768 768 48 48 r2682Part0 r2682Part1
private theorem r2682S1536N1172 : Budget r2682Packed 2682 r2682Den 1536 1172 2458 := @join r2682Packed 2682 r2682Den 1536 768 404 48 2410 r2682Part2 r2682Part3
private theorem r2682S0N2708 : Budget r2682Packed 2682 r2682Den 0 2708 2554 := @join r2682Packed 2682 r2682Den 0 1536 1172 96 2458 r2682S0N1536 r2682S1536N1172
theorem r2682 : (∑ j : Row, |coeff 2682 j|) ≤ 8/10^11 :=
  close_row 2682 (p:=r2682Packed) (d:=r2682Den) (b:=2554) r2682Bits r2682Scale (by decide) r2682S0N2708
#print axioms r2682
end HopfSpec.MixedReport.FrozenRows.RowBatch
