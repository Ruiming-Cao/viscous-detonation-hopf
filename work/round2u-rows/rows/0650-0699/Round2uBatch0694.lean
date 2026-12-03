import Round2uBatch0694P0
import Round2uBatch0694P1
import Round2uBatch0694P2
import Round2uBatch0694P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0694S0N1536 : Budget r0694Packed 694 r0694Den 0 1536 2672 := @join r0694Packed 694 r0694Den 0 768 768 299 2373 r0694Part0 r0694Part1
private theorem r0694S1536N1172 : Budget r0694Packed 694 r0694Den 1536 1172 2455 := @join r0694Packed 694 r0694Den 1536 768 404 2430 25 r0694Part2 r0694Part3
private theorem r0694S0N2708 : Budget r0694Packed 694 r0694Den 0 2708 5127 := @join r0694Packed 694 r0694Den 0 1536 1172 2672 2455 r0694S0N1536 r0694S1536N1172
theorem r0694 : (∑ j : Row, |coeff 694 j|) ≤ 8/10^11 :=
  close_row 694 (p:=r0694Packed) (d:=r0694Den) (b:=5127) r0694Bits r0694Scale (by decide) r0694S0N2708
#print axioms r0694
end HopfSpec.MixedReport.FrozenRows.RowBatch
