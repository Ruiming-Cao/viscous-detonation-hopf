import Round2uBatch1764P0
import Round2uBatch1764P1
import Round2uBatch1764P2
import Round2uBatch1764P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1764S0N1536 : Budget r1764Packed 1764 r1764Den 0 1536 96 := @join r1764Packed 1764 r1764Den 0 768 768 48 48 r1764Part0 r1764Part1
private theorem r1764S1536N1172 : Budget r1764Packed 1764 r1764Den 1536 1172 421 := @join r1764Packed 1764 r1764Den 1536 768 404 396 25 r1764Part2 r1764Part3
private theorem r1764S0N2708 : Budget r1764Packed 1764 r1764Den 0 2708 517 := @join r1764Packed 1764 r1764Den 0 1536 1172 96 421 r1764S0N1536 r1764S1536N1172
theorem r1764 : (∑ j : Row, |coeff 1764 j|) ≤ 8/10^11 :=
  close_row 1764 (p:=r1764Packed) (d:=r1764Den) (b:=517) r1764Bits r1764Scale (by decide) r1764S0N2708
#print axioms r1764
end HopfSpec.MixedReport.FrozenRows.RowBatch
