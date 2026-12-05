import Round2uBatch1402P0
import Round2uBatch1402P1
import Round2uBatch1402P2
import Round2uBatch1402P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1402S0N1536 : Budget r1402Packed 1402 r1402Den 0 1536 553 := @join r1402Packed 1402 r1402Den 0 768 768 48 505 r1402Part0 r1402Part1
private theorem r1402S1536N1172 : Budget r1402Packed 1402 r1402Den 1536 1172 2213 := @join r1402Packed 1402 r1402Den 1536 768 404 2187 26 r1402Part2 r1402Part3
private theorem r1402S0N2708 : Budget r1402Packed 1402 r1402Den 0 2708 2766 := @join r1402Packed 1402 r1402Den 0 1536 1172 553 2213 r1402S0N1536 r1402S1536N1172
theorem r1402 : (∑ j : Row, |coeff 1402 j|) ≤ 8/10^11 :=
  close_row 1402 (p:=r1402Packed) (d:=r1402Den) (b:=2766) r1402Bits r1402Scale (by decide) r1402S0N2708
#print axioms r1402
end HopfSpec.MixedReport.FrozenRows.RowBatch
