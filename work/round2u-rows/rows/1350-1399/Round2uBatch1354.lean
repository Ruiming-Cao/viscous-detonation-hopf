import Round2uBatch1354P0
import Round2uBatch1354P1
import Round2uBatch1354P2
import Round2uBatch1354P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1354S0N1536 : Budget r1354Packed 1354 r1354Den 0 1536 667 := @join r1354Packed 1354 r1354Den 0 768 768 48 619 r1354Part0 r1354Part1
private theorem r1354S1536N1172 : Budget r1354Packed 1354 r1354Den 1536 1172 2497 := @join r1354Packed 1354 r1354Den 1536 768 404 2472 25 r1354Part2 r1354Part3
private theorem r1354S0N2708 : Budget r1354Packed 1354 r1354Den 0 2708 3164 := @join r1354Packed 1354 r1354Den 0 1536 1172 667 2497 r1354S0N1536 r1354S1536N1172
theorem r1354 : (∑ j : Row, |coeff 1354 j|) ≤ 8/10^11 :=
  close_row 1354 (p:=r1354Packed) (d:=r1354Den) (b:=3164) r1354Bits r1354Scale (by decide) r1354S0N2708
#print axioms r1354
end HopfSpec.MixedReport.FrozenRows.RowBatch
