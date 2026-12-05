import Round2uBatch2479P0
import Round2uBatch2479P1
import Round2uBatch2479P2
import Round2uBatch2479P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2479S0N1536 : Budget r2479Packed 2479 r2479Den 0 1536 96 := @join r2479Packed 2479 r2479Den 0 768 768 48 48 r2479Part0 r2479Part1
private theorem r2479S1536N1172 : Budget r2479Packed 2479 r2479Den 1536 1172 1771 := @join r2479Packed 2479 r2479Den 1536 768 404 48 1723 r2479Part2 r2479Part3
private theorem r2479S0N2708 : Budget r2479Packed 2479 r2479Den 0 2708 1867 := @join r2479Packed 2479 r2479Den 0 1536 1172 96 1771 r2479S0N1536 r2479S1536N1172
theorem r2479 : (∑ j : Row, |coeff 2479 j|) ≤ 8/10^11 :=
  close_row 2479 (p:=r2479Packed) (d:=r2479Den) (b:=1867) r2479Bits r2479Scale (by decide) r2479S0N2708
#print axioms r2479
end HopfSpec.MixedReport.FrozenRows.RowBatch
