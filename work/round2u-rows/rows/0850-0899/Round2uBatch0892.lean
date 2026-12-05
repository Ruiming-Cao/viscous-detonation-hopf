import Round2uBatch0892P0
import Round2uBatch0892P1
import Round2uBatch0892P2
import Round2uBatch0892P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0892S0N1536 : Budget r0892Packed 892 r0892Den 0 1536 547 := @join r0892Packed 892 r0892Den 0 768 768 48 499 r0892Part0 r0892Part1
private theorem r0892S1536N1172 : Budget r0892Packed 892 r0892Den 1536 1172 649 := @join r0892Packed 892 r0892Den 1536 768 404 624 25 r0892Part2 r0892Part3
private theorem r0892S0N2708 : Budget r0892Packed 892 r0892Den 0 2708 1196 := @join r0892Packed 892 r0892Den 0 1536 1172 547 649 r0892S0N1536 r0892S1536N1172
theorem r0892 : (∑ j : Row, |coeff 892 j|) ≤ 8/10^11 :=
  close_row 892 (p:=r0892Packed) (d:=r0892Den) (b:=1196) r0892Bits r0892Scale (by decide) r0892S0N2708
#print axioms r0892
end HopfSpec.MixedReport.FrozenRows.RowBatch
