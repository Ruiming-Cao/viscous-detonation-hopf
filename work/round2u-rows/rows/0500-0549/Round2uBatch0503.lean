import Round2uBatch0503P0
import Round2uBatch0503P1
import Round2uBatch0503P2
import Round2uBatch0503P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0503S0N1536 : Budget r0503Packed 503 r0503Den 0 1536 1098 := @join r0503Packed 503 r0503Den 0 768 768 333 765 r0503Part0 r0503Part1
private theorem r0503S1536N1172 : Budget r0503Packed 503 r0503Den 1536 1172 818 := @join r0503Packed 503 r0503Den 1536 768 404 793 25 r0503Part2 r0503Part3
private theorem r0503S0N2708 : Budget r0503Packed 503 r0503Den 0 2708 1916 := @join r0503Packed 503 r0503Den 0 1536 1172 1098 818 r0503S0N1536 r0503S1536N1172
theorem r0503 : (∑ j : Row, |coeff 503 j|) ≤ 8/10^11 :=
  close_row 503 (p:=r0503Packed) (d:=r0503Den) (b:=1916) r0503Bits r0503Scale (by decide) r0503S0N2708
#print axioms r0503
end HopfSpec.MixedReport.FrozenRows.RowBatch
