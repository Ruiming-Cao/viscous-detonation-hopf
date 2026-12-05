import Round2uBatch1051P0
import Round2uBatch1051P1
import Round2uBatch1051P2
import Round2uBatch1051P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1051S0N1536 : Budget r1051Packed 1051 r1051Den 0 1536 570 := @join r1051Packed 1051 r1051Den 0 768 768 48 522 r1051Part0 r1051Part1
private theorem r1051S1536N1172 : Budget r1051Packed 1051 r1051Den 1536 1172 790 := @join r1051Packed 1051 r1051Den 1536 768 404 765 25 r1051Part2 r1051Part3
private theorem r1051S0N2708 : Budget r1051Packed 1051 r1051Den 0 2708 1360 := @join r1051Packed 1051 r1051Den 0 1536 1172 570 790 r1051S0N1536 r1051S1536N1172
theorem r1051 : (∑ j : Row, |coeff 1051 j|) ≤ 8/10^11 :=
  close_row 1051 (p:=r1051Packed) (d:=r1051Den) (b:=1360) r1051Bits r1051Scale (by decide) r1051S0N2708
#print axioms r1051
end HopfSpec.MixedReport.FrozenRows.RowBatch
