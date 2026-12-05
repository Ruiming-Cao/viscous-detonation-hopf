import Round2uBatch0943P0
import Round2uBatch0943P1
import Round2uBatch0943P2
import Round2uBatch0943P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0943S0N1536 : Budget r0943Packed 943 r0943Den 0 1536 693 := @join r0943Packed 943 r0943Den 0 768 768 48 645 r0943Part0 r0943Part1
private theorem r0943S1536N1172 : Budget r0943Packed 943 r0943Den 1536 1172 781 := @join r0943Packed 943 r0943Den 1536 768 404 756 25 r0943Part2 r0943Part3
private theorem r0943S0N2708 : Budget r0943Packed 943 r0943Den 0 2708 1474 := @join r0943Packed 943 r0943Den 0 1536 1172 693 781 r0943S0N1536 r0943S1536N1172
theorem r0943 : (∑ j : Row, |coeff 943 j|) ≤ 8/10^11 :=
  close_row 943 (p:=r0943Packed) (d:=r0943Den) (b:=1474) r0943Bits r0943Scale (by decide) r0943S0N2708
#print axioms r0943
end HopfSpec.MixedReport.FrozenRows.RowBatch
