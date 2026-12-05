import Round2uBatch1943P0
import Round2uBatch1943P1
import Round2uBatch1943P2
import Round2uBatch1943P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1943S0N1536 : Budget r1943Packed 1943 r1943Den 0 1536 96 := @join r1943Packed 1943 r1943Den 0 768 768 48 48 r1943Part0 r1943Part1
private theorem r1943S1536N1172 : Budget r1943Packed 1943 r1943Den 1536 1172 384 := @join r1943Packed 1943 r1943Den 1536 768 404 359 25 r1943Part2 r1943Part3
private theorem r1943S0N2708 : Budget r1943Packed 1943 r1943Den 0 2708 480 := @join r1943Packed 1943 r1943Den 0 1536 1172 96 384 r1943S0N1536 r1943S1536N1172
theorem r1943 : (∑ j : Row, |coeff 1943 j|) ≤ 8/10^11 :=
  close_row 1943 (p:=r1943Packed) (d:=r1943Den) (b:=480) r1943Bits r1943Scale (by decide) r1943S0N2708
#print axioms r1943
end HopfSpec.MixedReport.FrozenRows.RowBatch
