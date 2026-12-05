import Round2uBatch1596P0
import Round2uBatch1596P1
import Round2uBatch1596P2
import Round2uBatch1596P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1596S0N1536 : Budget r1596Packed 1596 r1596Den 0 1536 96 := @join r1596Packed 1596 r1596Den 0 768 768 48 48 r1596Part0 r1596Part1
private theorem r1596S1536N1172 : Budget r1596Packed 1596 r1596Den 1536 1172 592 := @join r1596Packed 1596 r1596Den 1536 768 404 567 25 r1596Part2 r1596Part3
private theorem r1596S0N2708 : Budget r1596Packed 1596 r1596Den 0 2708 688 := @join r1596Packed 1596 r1596Den 0 1536 1172 96 592 r1596S0N1536 r1596S1536N1172
theorem r1596 : (∑ j : Row, |coeff 1596 j|) ≤ 8/10^11 :=
  close_row 1596 (p:=r1596Packed) (d:=r1596Den) (b:=688) r1596Bits r1596Scale (by decide) r1596S0N2708
#print axioms r1596
end HopfSpec.MixedReport.FrozenRows.RowBatch
