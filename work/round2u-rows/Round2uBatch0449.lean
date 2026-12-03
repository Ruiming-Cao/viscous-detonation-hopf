import Round2uBatch0449P0
import Round2uBatch0449P1
import Round2uBatch0449P2
import Round2uBatch0449P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0449S0N1536 : Budget r0449Packed 449 r0449Den 0 1536 1983 := @join r0449Packed 449 r0449Den 0 768 768 582 1401 r0449Part0 r0449Part1
private theorem r0449S1536N1172 : Budget r0449Packed 449 r0449Den 1536 1172 1421 := @join r0449Packed 449 r0449Den 1536 768 404 1396 25 r0449Part2 r0449Part3
private theorem r0449S0N2708 : Budget r0449Packed 449 r0449Den 0 2708 3404 := @join r0449Packed 449 r0449Den 0 1536 1172 1983 1421 r0449S0N1536 r0449S1536N1172
theorem r0449 : (∑ j : Row, |coeff 449 j|) ≤ 8/10^11 :=
  close_row 449 (p:=r0449Packed) (d:=r0449Den) (b:=3404) r0449Bits r0449Scale (by decide) r0449S0N2708
#print axioms r0449
end HopfSpec.MixedReport.FrozenRows.RowBatch
