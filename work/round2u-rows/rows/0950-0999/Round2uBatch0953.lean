import Round2uBatch0953P0
import Round2uBatch0953P1
import Round2uBatch0953P2
import Round2uBatch0953P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0953S0N1536 : Budget r0953Packed 953 r0953Den 0 1536 1121 := @join r0953Packed 953 r0953Den 0 768 768 48 1073 r0953Part0 r0953Part1
private theorem r0953S1536N1172 : Budget r0953Packed 953 r0953Den 1536 1172 1389 := @join r0953Packed 953 r0953Den 1536 768 404 1364 25 r0953Part2 r0953Part3
private theorem r0953S0N2708 : Budget r0953Packed 953 r0953Den 0 2708 2510 := @join r0953Packed 953 r0953Den 0 1536 1172 1121 1389 r0953S0N1536 r0953S1536N1172
theorem r0953 : (∑ j : Row, |coeff 953 j|) ≤ 8/10^11 :=
  close_row 953 (p:=r0953Packed) (d:=r0953Den) (b:=2510) r0953Bits r0953Scale (by decide) r0953S0N2708
#print axioms r0953
end HopfSpec.MixedReport.FrozenRows.RowBatch
