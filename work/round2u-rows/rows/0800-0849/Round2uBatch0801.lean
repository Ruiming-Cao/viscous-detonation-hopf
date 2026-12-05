import Round2uBatch0801P0
import Round2uBatch0801P1
import Round2uBatch0801P2
import Round2uBatch0801P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0801S0N1536 : Budget r0801Packed 801 r0801Den 0 1536 1355 := @join r0801Packed 801 r0801Den 0 768 768 48 1307 r0801Part0 r0801Part1
private theorem r0801S1536N1172 : Budget r0801Packed 801 r0801Den 1536 1172 1405 := @join r0801Packed 801 r0801Den 1536 768 404 1380 25 r0801Part2 r0801Part3
private theorem r0801S0N2708 : Budget r0801Packed 801 r0801Den 0 2708 2760 := @join r0801Packed 801 r0801Den 0 1536 1172 1355 1405 r0801S0N1536 r0801S1536N1172
theorem r0801 : (∑ j : Row, |coeff 801 j|) ≤ 8/10^11 :=
  close_row 801 (p:=r0801Packed) (d:=r0801Den) (b:=2760) r0801Bits r0801Scale (by decide) r0801S0N2708
#print axioms r0801
end HopfSpec.MixedReport.FrozenRows.RowBatch
