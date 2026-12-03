import Round2uBatch0402P0
import Round2uBatch0402P1
import Round2uBatch0402P2
import Round2uBatch0402P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0402S0N1536 : Budget r0402Packed 402 r0402Den 0 1536 3545 := @join r0402Packed 402 r0402Den 0 768 768 1148 2397 r0402Part0 r0402Part1
private theorem r0402S1536N1172 : Budget r0402Packed 402 r0402Den 1536 1172 2281 := @join r0402Packed 402 r0402Den 1536 768 404 2254 27 r0402Part2 r0402Part3
private theorem r0402S0N2708 : Budget r0402Packed 402 r0402Den 0 2708 5826 := @join r0402Packed 402 r0402Den 0 1536 1172 3545 2281 r0402S0N1536 r0402S1536N1172
theorem r0402 : (∑ j : Row, |coeff 402 j|) ≤ 8/10^11 :=
  close_row 402 (p:=r0402Packed) (d:=r0402Den) (b:=5826) r0402Bits r0402Scale (by decide) r0402S0N2708
#print axioms r0402
end HopfSpec.MixedReport.FrozenRows.RowBatch
