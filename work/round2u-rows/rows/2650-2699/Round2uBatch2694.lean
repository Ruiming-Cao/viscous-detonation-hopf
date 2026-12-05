import Round2uBatch2694P0
import Round2uBatch2694P1
import Round2uBatch2694P2
import Round2uBatch2694P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2694S0N1536 : Budget r2694Packed 2694 r2694Den 0 1536 96 := @join r2694Packed 2694 r2694Den 0 768 768 48 48 r2694Part0 r2694Part1
private theorem r2694S1536N1172 : Budget r2694Packed 2694 r2694Den 1536 1172 1779 := @join r2694Packed 2694 r2694Den 1536 768 404 48 1731 r2694Part2 r2694Part3
private theorem r2694S0N2708 : Budget r2694Packed 2694 r2694Den 0 2708 1875 := @join r2694Packed 2694 r2694Den 0 1536 1172 96 1779 r2694S0N1536 r2694S1536N1172
theorem r2694 : (∑ j : Row, |coeff 2694 j|) ≤ 8/10^11 :=
  close_row 2694 (p:=r2694Packed) (d:=r2694Den) (b:=1875) r2694Bits r2694Scale (by decide) r2694S0N2708
#print axioms r2694
end HopfSpec.MixedReport.FrozenRows.RowBatch
