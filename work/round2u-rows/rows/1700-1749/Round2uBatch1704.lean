import Round2uBatch1704P0
import Round2uBatch1704P1
import Round2uBatch1704P2
import Round2uBatch1704P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1704S0N1536 : Budget r1704Packed 1704 r1704Den 0 1536 96 := @join r1704Packed 1704 r1704Den 0 768 768 48 48 r1704Part0 r1704Part1
private theorem r1704S1536N1172 : Budget r1704Packed 1704 r1704Den 1536 1172 435 := @join r1704Packed 1704 r1704Den 1536 768 404 410 25 r1704Part2 r1704Part3
private theorem r1704S0N2708 : Budget r1704Packed 1704 r1704Den 0 2708 531 := @join r1704Packed 1704 r1704Den 0 1536 1172 96 435 r1704S0N1536 r1704S1536N1172
theorem r1704 : (∑ j : Row, |coeff 1704 j|) ≤ 8/10^11 :=
  close_row 1704 (p:=r1704Packed) (d:=r1704Den) (b:=531) r1704Bits r1704Scale (by decide) r1704S0N2708
#print axioms r1704
end HopfSpec.MixedReport.FrozenRows.RowBatch
