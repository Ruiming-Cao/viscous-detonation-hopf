import Round2uBatch1856P0
import Round2uBatch1856P1
import Round2uBatch1856P2
import Round2uBatch1856P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1856S0N1536 : Budget r1856Packed 1856 r1856Den 0 1536 96 := @join r1856Packed 1856 r1856Den 0 768 768 48 48 r1856Part0 r1856Part1
private theorem r1856S1536N1172 : Budget r1856Packed 1856 r1856Den 1536 1172 365 := @join r1856Packed 1856 r1856Den 1536 768 404 340 25 r1856Part2 r1856Part3
private theorem r1856S0N2708 : Budget r1856Packed 1856 r1856Den 0 2708 461 := @join r1856Packed 1856 r1856Den 0 1536 1172 96 365 r1856S0N1536 r1856S1536N1172
theorem r1856 : (∑ j : Row, |coeff 1856 j|) ≤ 8/10^11 :=
  close_row 1856 (p:=r1856Packed) (d:=r1856Den) (b:=461) r1856Bits r1856Scale (by decide) r1856S0N2708
#print axioms r1856
end HopfSpec.MixedReport.FrozenRows.RowBatch
