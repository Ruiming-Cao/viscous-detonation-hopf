import Round2uBatch1016P0
import Round2uBatch1016P1
import Round2uBatch1016P2
import Round2uBatch1016P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1016S0N1536 : Budget r1016Packed 1016 r1016Den 0 1536 452 := @join r1016Packed 1016 r1016Den 0 768 768 48 404 r1016Part0 r1016Part1
private theorem r1016S1536N1172 : Budget r1016Packed 1016 r1016Den 1536 1172 602 := @join r1016Packed 1016 r1016Den 1536 768 404 577 25 r1016Part2 r1016Part3
private theorem r1016S0N2708 : Budget r1016Packed 1016 r1016Den 0 2708 1054 := @join r1016Packed 1016 r1016Den 0 1536 1172 452 602 r1016S0N1536 r1016S1536N1172
theorem r1016 : (∑ j : Row, |coeff 1016 j|) ≤ 8/10^11 :=
  close_row 1016 (p:=r1016Packed) (d:=r1016Den) (b:=1054) r1016Bits r1016Scale (by decide) r1016S0N2708
#print axioms r1016
end HopfSpec.MixedReport.FrozenRows.RowBatch
