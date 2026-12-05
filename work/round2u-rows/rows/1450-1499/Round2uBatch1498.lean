import Round2uBatch1498P0
import Round2uBatch1498P1
import Round2uBatch1498P2
import Round2uBatch1498P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1498S0N1536 : Budget r1498Packed 1498 r1498Den 0 1536 276 := @join r1498Packed 1498 r1498Den 0 768 768 48 228 r1498Part0 r1498Part1
private theorem r1498S1536N1172 : Budget r1498Packed 1498 r1498Den 1536 1172 2367 := @join r1498Packed 1498 r1498Den 1536 768 404 2341 26 r1498Part2 r1498Part3
private theorem r1498S0N2708 : Budget r1498Packed 1498 r1498Den 0 2708 2643 := @join r1498Packed 1498 r1498Den 0 1536 1172 276 2367 r1498S0N1536 r1498S1536N1172
theorem r1498 : (∑ j : Row, |coeff 1498 j|) ≤ 8/10^11 :=
  close_row 1498 (p:=r1498Packed) (d:=r1498Den) (b:=2643) r1498Bits r1498Scale (by decide) r1498S0N2708
#print axioms r1498
end HopfSpec.MixedReport.FrozenRows.RowBatch
