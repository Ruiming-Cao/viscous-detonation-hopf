import Round2uBatch0354P0
import Round2uBatch0354P1
import Round2uBatch0354P2
import Round2uBatch0354P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0354S0N1536 : Budget r0354Packed 354 r0354Den 0 1536 3729 := @join r0354Packed 354 r0354Den 0 768 768 1270 2459 r0354Part0 r0354Part1
private theorem r0354S1536N1172 : Budget r0354Packed 354 r0354Den 1536 1172 2220 := @join r0354Packed 354 r0354Den 1536 768 404 2193 27 r0354Part2 r0354Part3
private theorem r0354S0N2708 : Budget r0354Packed 354 r0354Den 0 2708 5949 := @join r0354Packed 354 r0354Den 0 1536 1172 3729 2220 r0354S0N1536 r0354S1536N1172
theorem r0354 : (∑ j : Row, |coeff 354 j|) ≤ 8/10^11 :=
  close_row 354 (p:=r0354Packed) (d:=r0354Den) (b:=5949) r0354Bits r0354Scale (by decide) r0354S0N2708
#print axioms r0354
end HopfSpec.MixedReport.FrozenRows.RowBatch
