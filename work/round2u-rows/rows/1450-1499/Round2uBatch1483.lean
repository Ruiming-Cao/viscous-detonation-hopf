import Round2uBatch1483P0
import Round2uBatch1483P1
import Round2uBatch1483P2
import Round2uBatch1483P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1483S0N1536 : Budget r1483Packed 1483 r1483Den 0 1536 204 := @join r1483Packed 1483 r1483Den 0 768 768 48 156 r1483Part0 r1483Part1
private theorem r1483S1536N1172 : Budget r1483Packed 1483 r1483Den 1536 1172 820 := @join r1483Packed 1483 r1483Den 1536 768 404 795 25 r1483Part2 r1483Part3
private theorem r1483S0N2708 : Budget r1483Packed 1483 r1483Den 0 2708 1024 := @join r1483Packed 1483 r1483Den 0 1536 1172 204 820 r1483S0N1536 r1483S1536N1172
theorem r1483 : (∑ j : Row, |coeff 1483 j|) ≤ 8/10^11 :=
  close_row 1483 (p:=r1483Packed) (d:=r1483Den) (b:=1024) r1483Bits r1483Scale (by decide) r1483S0N2708
#print axioms r1483
end HopfSpec.MixedReport.FrozenRows.RowBatch
