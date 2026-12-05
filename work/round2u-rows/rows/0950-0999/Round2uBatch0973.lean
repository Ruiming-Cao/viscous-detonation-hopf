import Round2uBatch0973P0
import Round2uBatch0973P1
import Round2uBatch0973P2
import Round2uBatch0973P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0973S0N1536 : Budget r0973Packed 973 r0973Den 0 1536 1104 := @join r0973Packed 973 r0973Den 0 768 768 48 1056 r0973Part0 r0973Part1
private theorem r0973S1536N1172 : Budget r0973Packed 973 r0973Den 1536 1172 1408 := @join r0973Packed 973 r0973Den 1536 768 404 1383 25 r0973Part2 r0973Part3
private theorem r0973S0N2708 : Budget r0973Packed 973 r0973Den 0 2708 2512 := @join r0973Packed 973 r0973Den 0 1536 1172 1104 1408 r0973S0N1536 r0973S1536N1172
theorem r0973 : (∑ j : Row, |coeff 973 j|) ≤ 8/10^11 :=
  close_row 973 (p:=r0973Packed) (d:=r0973Den) (b:=2512) r0973Bits r0973Scale (by decide) r0973S0N2708
#print axioms r0973
end HopfSpec.MixedReport.FrozenRows.RowBatch
