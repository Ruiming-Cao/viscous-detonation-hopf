import Round2uBatch2449P0
import Round2uBatch2449P1
import Round2uBatch2449P2
import Round2uBatch2449P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2449S0N1536 : Budget r2449Packed 2449 r2449Den 0 1536 96 := @join r2449Packed 2449 r2449Den 0 768 768 48 48 r2449Part0 r2449Part1
private theorem r2449S1536N1172 : Budget r2449Packed 2449 r2449Den 1536 1172 2680 := @join r2449Packed 2449 r2449Den 1536 768 404 48 2632 r2449Part2 r2449Part3
private theorem r2449S0N2708 : Budget r2449Packed 2449 r2449Den 0 2708 2776 := @join r2449Packed 2449 r2449Den 0 1536 1172 96 2680 r2449S0N1536 r2449S1536N1172
theorem r2449 : (∑ j : Row, |coeff 2449 j|) ≤ 8/10^11 :=
  close_row 2449 (p:=r2449Packed) (d:=r2449Den) (b:=2776) r2449Bits r2449Scale (by decide) r2449S0N2708
#print axioms r2449
end HopfSpec.MixedReport.FrozenRows.RowBatch
