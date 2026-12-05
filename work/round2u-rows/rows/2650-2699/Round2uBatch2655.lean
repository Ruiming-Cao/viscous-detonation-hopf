import Round2uBatch2655P0
import Round2uBatch2655P1
import Round2uBatch2655P2
import Round2uBatch2655P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2655S0N1536 : Budget r2655Packed 2655 r2655Den 0 1536 96 := @join r2655Packed 2655 r2655Den 0 768 768 48 48 r2655Part0 r2655Part1
private theorem r2655S1536N1172 : Budget r2655Packed 2655 r2655Den 1536 1172 1012 := @join r2655Packed 2655 r2655Den 1536 768 404 48 964 r2655Part2 r2655Part3
private theorem r2655S0N2708 : Budget r2655Packed 2655 r2655Den 0 2708 1108 := @join r2655Packed 2655 r2655Den 0 1536 1172 96 1012 r2655S0N1536 r2655S1536N1172
theorem r2655 : (∑ j : Row, |coeff 2655 j|) ≤ 8/10^11 :=
  close_row 2655 (p:=r2655Packed) (d:=r2655Den) (b:=1108) r2655Bits r2655Scale (by decide) r2655S0N2708
#print axioms r2655
end HopfSpec.MixedReport.FrozenRows.RowBatch
