import Round2uBatch1266P0
import Round2uBatch1266P1
import Round2uBatch1266P2
import Round2uBatch1266P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1266S0N1536 : Budget r1266Packed 1266 r1266Den 0 1536 1012 := @join r1266Packed 1266 r1266Den 0 768 768 48 964 r1266Part0 r1266Part1
private theorem r1266S1536N1172 : Budget r1266Packed 1266 r1266Den 1536 1172 2234 := @join r1266Packed 1266 r1266Den 1536 768 404 2209 25 r1266Part2 r1266Part3
private theorem r1266S0N2708 : Budget r1266Packed 1266 r1266Den 0 2708 3246 := @join r1266Packed 1266 r1266Den 0 1536 1172 1012 2234 r1266S0N1536 r1266S1536N1172
theorem r1266 : (∑ j : Row, |coeff 1266 j|) ≤ 8/10^11 :=
  close_row 1266 (p:=r1266Packed) (d:=r1266Den) (b:=3246) r1266Bits r1266Scale (by decide) r1266S0N2708
#print axioms r1266
end HopfSpec.MixedReport.FrozenRows.RowBatch
