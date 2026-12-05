import Round2uBatch2430P0
import Round2uBatch2430P1
import Round2uBatch2430P2
import Round2uBatch2430P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2430S0N1536 : Budget r2430Packed 2430 r2430Den 0 1536 96 := @join r2430Packed 2430 r2430Den 0 768 768 48 48 r2430Part0 r2430Part1
private theorem r2430S1536N1172 : Budget r2430Packed 2430 r2430Den 1536 1172 2849 := @join r2430Packed 2430 r2430Den 1536 768 404 48 2801 r2430Part2 r2430Part3
private theorem r2430S0N2708 : Budget r2430Packed 2430 r2430Den 0 2708 2945 := @join r2430Packed 2430 r2430Den 0 1536 1172 96 2849 r2430S0N1536 r2430S1536N1172
theorem r2430 : (∑ j : Row, |coeff 2430 j|) ≤ 8/10^11 :=
  close_row 2430 (p:=r2430Packed) (d:=r2430Den) (b:=2945) r2430Bits r2430Scale (by decide) r2430S0N2708
#print axioms r2430
end HopfSpec.MixedReport.FrozenRows.RowBatch
