import Round2uBatch2591P0
import Round2uBatch2591P1
import Round2uBatch2591P2
import Round2uBatch2591P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2591S0N1536 : Budget r2591Packed 2591 r2591Den 0 1536 96 := @join r2591Packed 2591 r2591Den 0 768 768 48 48 r2591Part0 r2591Part1
private theorem r2591S1536N1172 : Budget r2591Packed 2591 r2591Den 1536 1172 692 := @join r2591Packed 2591 r2591Den 1536 768 404 48 644 r2591Part2 r2591Part3
private theorem r2591S0N2708 : Budget r2591Packed 2591 r2591Den 0 2708 788 := @join r2591Packed 2591 r2591Den 0 1536 1172 96 692 r2591S0N1536 r2591S1536N1172
theorem r2591 : (∑ j : Row, |coeff 2591 j|) ≤ 8/10^11 :=
  close_row 2591 (p:=r2591Packed) (d:=r2591Den) (b:=788) r2591Bits r2591Scale (by decide) r2591S0N2708
#print axioms r2591
end HopfSpec.MixedReport.FrozenRows.RowBatch
