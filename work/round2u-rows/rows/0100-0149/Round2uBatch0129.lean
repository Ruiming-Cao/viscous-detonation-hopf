import Round2uBatch0129P0
import Round2uBatch0129P1
import Round2uBatch0129P2
import Round2uBatch0129P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0129S0N1536 : Budget r0129Packed 129 r0129Den 0 1536 2445 := @join r0129Packed 129 r0129Den 0 768 768 1073 1372 r0129Part0 r0129Part1
private theorem r0129S1536N1172 : Budget r0129Packed 129 r0129Den 1536 1172 1503 := @join r0129Packed 129 r0129Den 1536 768 404 1478 25 r0129Part2 r0129Part3
private theorem r0129S0N2708 : Budget r0129Packed 129 r0129Den 0 2708 3948 := @join r0129Packed 129 r0129Den 0 1536 1172 2445 1503 r0129S0N1536 r0129S1536N1172
theorem r0129 : (∑ j : Row, |coeff 129 j|) ≤ 8/10^11 :=
  close_row 129 (p:=r0129Packed) (d:=r0129Den) (b:=3948) r0129Bits r0129Scale (by decide) r0129S0N2708
#print axioms r0129
end HopfSpec.MixedReport.FrozenRows.RowBatch
