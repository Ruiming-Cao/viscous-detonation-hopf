import Round2uBatch1025P0
import Round2uBatch1025P1
import Round2uBatch1025P2
import Round2uBatch1025P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1025S0N1536 : Budget r1025Packed 1025 r1025Den 0 1536 1069 := @join r1025Packed 1025 r1025Den 0 768 768 48 1021 r1025Part0 r1025Part1
private theorem r1025S1536N1172 : Budget r1025Packed 1025 r1025Den 1536 1172 1380 := @join r1025Packed 1025 r1025Den 1536 768 404 1355 25 r1025Part2 r1025Part3
private theorem r1025S0N2708 : Budget r1025Packed 1025 r1025Den 0 2708 2449 := @join r1025Packed 1025 r1025Den 0 1536 1172 1069 1380 r1025S0N1536 r1025S1536N1172
theorem r1025 : (∑ j : Row, |coeff 1025 j|) ≤ 8/10^11 :=
  close_row 1025 (p:=r1025Packed) (d:=r1025Den) (b:=2449) r1025Bits r1025Scale (by decide) r1025S0N2708
#print axioms r1025
end HopfSpec.MixedReport.FrozenRows.RowBatch
