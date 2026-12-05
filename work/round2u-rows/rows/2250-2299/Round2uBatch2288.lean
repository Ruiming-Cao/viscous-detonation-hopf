import Round2uBatch2288P0
import Round2uBatch2288P1
import Round2uBatch2288P2
import Round2uBatch2288P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2288S0N1536 : Budget r2288Packed 2288 r2288Den 0 1536 96 := @join r2288Packed 2288 r2288Den 0 768 768 48 48 r2288Part0 r2288Part1
private theorem r2288S1536N1172 : Budget r2288Packed 2288 r2288Den 1536 1172 130 := @join r2288Packed 2288 r2288Den 1536 768 404 74 56 r2288Part2 r2288Part3
private theorem r2288S0N2708 : Budget r2288Packed 2288 r2288Den 0 2708 226 := @join r2288Packed 2288 r2288Den 0 1536 1172 96 130 r2288S0N1536 r2288S1536N1172
theorem r2288 : (∑ j : Row, |coeff 2288 j|) ≤ 8/10^11 :=
  close_row 2288 (p:=r2288Packed) (d:=r2288Den) (b:=226) r2288Bits r2288Scale (by decide) r2288S0N2708
#print axioms r2288
end HopfSpec.MixedReport.FrozenRows.RowBatch
