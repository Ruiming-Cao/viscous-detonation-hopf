import Round2uBatch1558P0
import Round2uBatch1558P1
import Round2uBatch1558P2
import Round2uBatch1558P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1558S0N1536 : Budget r1558Packed 1558 r1558Den 0 1536 96 := @join r1558Packed 1558 r1558Den 0 768 768 48 48 r1558Part0 r1558Part1
private theorem r1558S1536N1172 : Budget r1558Packed 1558 r1558Den 1536 1172 2356 := @join r1558Packed 1558 r1558Den 1536 768 404 2331 25 r1558Part2 r1558Part3
private theorem r1558S0N2708 : Budget r1558Packed 1558 r1558Den 0 2708 2452 := @join r1558Packed 1558 r1558Den 0 1536 1172 96 2356 r1558S0N1536 r1558S1536N1172
theorem r1558 : (∑ j : Row, |coeff 1558 j|) ≤ 8/10^11 :=
  close_row 1558 (p:=r1558Packed) (d:=r1558Den) (b:=2452) r1558Bits r1558Scale (by decide) r1558S0N2708
#print axioms r1558
end HopfSpec.MixedReport.FrozenRows.RowBatch
