import Round2uBatch2402P0
import Round2uBatch2402P1
import Round2uBatch2402P2
import Round2uBatch2402P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2402S0N1536 : Budget r2402Packed 2402 r2402Den 0 1536 96 := @join r2402Packed 2402 r2402Den 0 768 768 48 48 r2402Part0 r2402Part1
private theorem r2402S1536N1172 : Budget r2402Packed 2402 r2402Den 1536 1172 1864 := @join r2402Packed 2402 r2402Den 1536 768 404 48 1816 r2402Part2 r2402Part3
private theorem r2402S0N2708 : Budget r2402Packed 2402 r2402Den 0 2708 1960 := @join r2402Packed 2402 r2402Den 0 1536 1172 96 1864 r2402S0N1536 r2402S1536N1172
theorem r2402 : (∑ j : Row, |coeff 2402 j|) ≤ 8/10^11 :=
  close_row 2402 (p:=r2402Packed) (d:=r2402Den) (b:=1960) r2402Bits r2402Scale (by decide) r2402S0N2708
#print axioms r2402
end HopfSpec.MixedReport.FrozenRows.RowBatch
