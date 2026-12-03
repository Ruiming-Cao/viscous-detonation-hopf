import Round2uBatch0485P0
import Round2uBatch0485P1
import Round2uBatch0485P2
import Round2uBatch0485P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0485S0N1536 : Budget r0485Packed 485 r0485Den 0 1536 1796 := @join r0485Packed 485 r0485Den 0 768 768 525 1271 r0485Part0 r0485Part1
private theorem r0485S1536N1172 : Budget r0485Packed 485 r0485Den 1536 1172 1479 := @join r0485Packed 485 r0485Den 1536 768 404 1454 25 r0485Part2 r0485Part3
private theorem r0485S0N2708 : Budget r0485Packed 485 r0485Den 0 2708 3275 := @join r0485Packed 485 r0485Den 0 1536 1172 1796 1479 r0485S0N1536 r0485S1536N1172
theorem r0485 : (∑ j : Row, |coeff 485 j|) ≤ 8/10^11 :=
  close_row 485 (p:=r0485Packed) (d:=r0485Den) (b:=3275) r0485Bits r0485Scale (by decide) r0485S0N2708
#print axioms r0485
end HopfSpec.MixedReport.FrozenRows.RowBatch
