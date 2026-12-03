import Round2uBatch0655P0
import Round2uBatch0655P1
import Round2uBatch0655P2
import Round2uBatch0655P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0655S0N1536 : Budget r0655Packed 655 r0655Den 0 1536 921 := @join r0655Packed 655 r0655Den 0 768 768 187 734 r0655Part0 r0655Part1
private theorem r0655S1536N1172 : Budget r0655Packed 655 r0655Den 1536 1172 775 := @join r0655Packed 655 r0655Den 1536 768 404 750 25 r0655Part2 r0655Part3
private theorem r0655S0N2708 : Budget r0655Packed 655 r0655Den 0 2708 1696 := @join r0655Packed 655 r0655Den 0 1536 1172 921 775 r0655S0N1536 r0655S1536N1172
theorem r0655 : (∑ j : Row, |coeff 655 j|) ≤ 8/10^11 :=
  close_row 655 (p:=r0655Packed) (d:=r0655Den) (b:=1696) r0655Bits r0655Scale (by decide) r0655S0N2708
#print axioms r0655
end HopfSpec.MixedReport.FrozenRows.RowBatch
