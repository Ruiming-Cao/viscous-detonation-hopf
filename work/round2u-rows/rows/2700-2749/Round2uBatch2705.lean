import Round2uBatch2705P0
import Round2uBatch2705P1
import Round2uBatch2705P2
import Round2uBatch2705P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2705S0N1536 : Budget r2705Packed 2705 r2705Den 0 1536 96 := @join r2705Packed 2705 r2705Den 0 768 768 48 48 r2705Part0 r2705Part1
private theorem r2705S1536N1172 : Budget r2705Packed 2705 r2705Den 1536 1172 305818 := @join r2705Packed 2705 r2705Den 1536 768 404 48 305770 r2705Part2 r2705Part3
private theorem r2705S0N2708 : Budget r2705Packed 2705 r2705Den 0 2708 305914 := @join r2705Packed 2705 r2705Den 0 1536 1172 96 305818 r2705S0N1536 r2705S1536N1172
theorem r2705 : (∑ j : Row, |coeff 2705 j|) ≤ 8/10^11 :=
  close_row 2705 (p:=r2705Packed) (d:=r2705Den) (b:=305914) r2705Bits r2705Scale (by decide) r2705S0N2708
#print axioms r2705
end HopfSpec.MixedReport.FrozenRows.RowBatch
