import Round2uBatch0351P0
import Round2uBatch0351P1
import Round2uBatch0351P2
import Round2uBatch0351P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0351S0N1536 : Budget r0351Packed 351 r0351Den 0 1536 1214 := @join r0351Packed 351 r0351Den 0 768 768 459 755 r0351Part0 r0351Part1
private theorem r0351S1536N1172 : Budget r0351Packed 351 r0351Den 1536 1172 777 := @join r0351Packed 351 r0351Den 1536 768 404 752 25 r0351Part2 r0351Part3
private theorem r0351S0N2708 : Budget r0351Packed 351 r0351Den 0 2708 1991 := @join r0351Packed 351 r0351Den 0 1536 1172 1214 777 r0351S0N1536 r0351S1536N1172
theorem r0351 : (∑ j : Row, |coeff 351 j|) ≤ 8/10^11 :=
  close_row 351 (p:=r0351Packed) (d:=r0351Den) (b:=1991) r0351Bits r0351Scale (by decide) r0351S0N2708
#print axioms r0351
end HopfSpec.MixedReport.FrozenRows.RowBatch
