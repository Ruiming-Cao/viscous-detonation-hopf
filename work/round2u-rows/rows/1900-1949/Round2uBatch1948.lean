import Round2uBatch1948P0
import Round2uBatch1948P1
import Round2uBatch1948P2
import Round2uBatch1948P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1948S0N1536 : Budget r1948Packed 1948 r1948Den 0 1536 96 := @join r1948Packed 1948 r1948Den 0 768 768 48 48 r1948Part0 r1948Part1
private theorem r1948S1536N1172 : Budget r1948Packed 1948 r1948Den 1536 1172 289 := @join r1948Packed 1948 r1948Den 1536 768 404 264 25 r1948Part2 r1948Part3
private theorem r1948S0N2708 : Budget r1948Packed 1948 r1948Den 0 2708 385 := @join r1948Packed 1948 r1948Den 0 1536 1172 96 289 r1948S0N1536 r1948S1536N1172
theorem r1948 : (∑ j : Row, |coeff 1948 j|) ≤ 8/10^11 :=
  close_row 1948 (p:=r1948Packed) (d:=r1948Den) (b:=385) r1948Bits r1948Scale (by decide) r1948S0N2708
#print axioms r1948
end HopfSpec.MixedReport.FrozenRows.RowBatch
