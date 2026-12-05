import Round2uBatch2538P0
import Round2uBatch2538P1
import Round2uBatch2538P2
import Round2uBatch2538P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2538S0N1536 : Budget r2538Packed 2538 r2538Den 0 1536 96 := @join r2538Packed 2538 r2538Den 0 768 768 48 48 r2538Part0 r2538Part1
private theorem r2538S1536N1172 : Budget r2538Packed 2538 r2538Den 1536 1172 5672 := @join r2538Packed 2538 r2538Den 1536 768 404 48 5624 r2538Part2 r2538Part3
private theorem r2538S0N2708 : Budget r2538Packed 2538 r2538Den 0 2708 5768 := @join r2538Packed 2538 r2538Den 0 1536 1172 96 5672 r2538S0N1536 r2538S1536N1172
theorem r2538 : (∑ j : Row, |coeff 2538 j|) ≤ 8/10^11 :=
  close_row 2538 (p:=r2538Packed) (d:=r2538Den) (b:=5768) r2538Bits r2538Scale (by decide) r2538S0N2708
#print axioms r2538
end HopfSpec.MixedReport.FrozenRows.RowBatch
