import Round2uBatch2326P0
import Round2uBatch2326P1
import Round2uBatch2326P2
import Round2uBatch2326P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2326S0N1536 : Budget r2326Packed 2326 r2326Den 0 1536 96 := @join r2326Packed 2326 r2326Den 0 768 768 48 48 r2326Part0 r2326Part1
private theorem r2326S1536N1172 : Budget r2326Packed 2326 r2326Den 1536 1172 491 := @join r2326Packed 2326 r2326Den 1536 768 404 52 439 r2326Part2 r2326Part3
private theorem r2326S0N2708 : Budget r2326Packed 2326 r2326Den 0 2708 587 := @join r2326Packed 2326 r2326Den 0 1536 1172 96 491 r2326S0N1536 r2326S1536N1172
theorem r2326 : (∑ j : Row, |coeff 2326 j|) ≤ 8/10^11 :=
  close_row 2326 (p:=r2326Packed) (d:=r2326Den) (b:=587) r2326Bits r2326Scale (by decide) r2326S0N2708
#print axioms r2326
end HopfSpec.MixedReport.FrozenRows.RowBatch
