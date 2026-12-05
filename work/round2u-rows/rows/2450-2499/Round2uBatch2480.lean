import Round2uBatch2480P0
import Round2uBatch2480P1
import Round2uBatch2480P2
import Round2uBatch2480P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2480S0N1536 : Budget r2480Packed 2480 r2480Den 0 1536 96 := @join r2480Packed 2480 r2480Den 0 768 768 48 48 r2480Part0 r2480Part1
private theorem r2480S1536N1172 : Budget r2480Packed 2480 r2480Den 1536 1172 1313 := @join r2480Packed 2480 r2480Den 1536 768 404 48 1265 r2480Part2 r2480Part3
private theorem r2480S0N2708 : Budget r2480Packed 2480 r2480Den 0 2708 1409 := @join r2480Packed 2480 r2480Den 0 1536 1172 96 1313 r2480S0N1536 r2480S1536N1172
theorem r2480 : (∑ j : Row, |coeff 2480 j|) ≤ 8/10^11 :=
  close_row 2480 (p:=r2480Packed) (d:=r2480Den) (b:=1409) r2480Bits r2480Scale (by decide) r2480S0N2708
#print axioms r2480
end HopfSpec.MixedReport.FrozenRows.RowBatch
