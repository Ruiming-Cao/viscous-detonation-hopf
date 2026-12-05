import Round2uBatch1538P0
import Round2uBatch1538P1
import Round2uBatch1538P2
import Round2uBatch1538P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1538S0N1536 : Budget r1538Packed 1538 r1538Den 0 1536 110 := @join r1538Packed 1538 r1538Den 0 768 768 48 62 r1538Part0 r1538Part1
private theorem r1538S1536N1172 : Budget r1538Packed 1538 r1538Den 1536 1172 2256 := @join r1538Packed 1538 r1538Den 1536 768 404 2231 25 r1538Part2 r1538Part3
private theorem r1538S0N2708 : Budget r1538Packed 1538 r1538Den 0 2708 2366 := @join r1538Packed 1538 r1538Den 0 1536 1172 110 2256 r1538S0N1536 r1538S1536N1172
theorem r1538 : (∑ j : Row, |coeff 1538 j|) ≤ 8/10^11 :=
  close_row 1538 (p:=r1538Packed) (d:=r1538Den) (b:=2366) r1538Bits r1538Scale (by decide) r1538S0N2708
#print axioms r1538
end HopfSpec.MixedReport.FrozenRows.RowBatch
