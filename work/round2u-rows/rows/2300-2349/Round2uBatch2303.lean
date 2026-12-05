import Round2uBatch2303P0
import Round2uBatch2303P1
import Round2uBatch2303P2
import Round2uBatch2303P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2303S0N1536 : Budget r2303Packed 2303 r2303Den 0 1536 96 := @join r2303Packed 2303 r2303Den 0 768 768 48 48 r2303Part0 r2303Part1
private theorem r2303S1536N1172 : Budget r2303Packed 2303 r2303Den 1536 1172 197 := @join r2303Packed 2303 r2303Den 1536 768 404 92 105 r2303Part2 r2303Part3
private theorem r2303S0N2708 : Budget r2303Packed 2303 r2303Den 0 2708 293 := @join r2303Packed 2303 r2303Den 0 1536 1172 96 197 r2303S0N1536 r2303S1536N1172
theorem r2303 : (∑ j : Row, |coeff 2303 j|) ≤ 8/10^11 :=
  close_row 2303 (p:=r2303Packed) (d:=r2303Den) (b:=293) r2303Bits r2303Scale (by decide) r2303S0N2708
#print axioms r2303
end HopfSpec.MixedReport.FrozenRows.RowBatch
