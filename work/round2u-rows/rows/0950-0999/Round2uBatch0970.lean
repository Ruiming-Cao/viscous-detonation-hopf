import Round2uBatch0970P0
import Round2uBatch0970P1
import Round2uBatch0970P2
import Round2uBatch0970P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0970S0N1536 : Budget r0970Packed 970 r0970Den 0 1536 1891 := @join r0970Packed 970 r0970Den 0 768 768 48 1843 r0970Part0 r0970Part1
private theorem r0970S1536N1172 : Budget r0970Packed 970 r0970Den 1536 1172 2273 := @join r0970Packed 970 r0970Den 1536 768 404 2248 25 r0970Part2 r0970Part3
private theorem r0970S0N2708 : Budget r0970Packed 970 r0970Den 0 2708 4164 := @join r0970Packed 970 r0970Den 0 1536 1172 1891 2273 r0970S0N1536 r0970S1536N1172
theorem r0970 : (∑ j : Row, |coeff 970 j|) ≤ 8/10^11 :=
  close_row 970 (p:=r0970Packed) (d:=r0970Den) (b:=4164) r0970Bits r0970Scale (by decide) r0970S0N2708
#print axioms r0970
end HopfSpec.MixedReport.FrozenRows.RowBatch
