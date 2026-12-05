import Round2uBatch2621P0
import Round2uBatch2621P1
import Round2uBatch2621P2
import Round2uBatch2621P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2621S0N1536 : Budget r2621Packed 2621 r2621Den 0 1536 96 := @join r2621Packed 2621 r2621Den 0 768 768 48 48 r2621Part0 r2621Part1
private theorem r2621S1536N1172 : Budget r2621Packed 2621 r2621Den 1536 1172 1643 := @join r2621Packed 2621 r2621Den 1536 768 404 48 1595 r2621Part2 r2621Part3
private theorem r2621S0N2708 : Budget r2621Packed 2621 r2621Den 0 2708 1739 := @join r2621Packed 2621 r2621Den 0 1536 1172 96 1643 r2621S0N1536 r2621S1536N1172
theorem r2621 : (∑ j : Row, |coeff 2621 j|) ≤ 8/10^11 :=
  close_row 2621 (p:=r2621Packed) (d:=r2621Den) (b:=1739) r2621Bits r2621Scale (by decide) r2621S0N2708
#print axioms r2621
end HopfSpec.MixedReport.FrozenRows.RowBatch
