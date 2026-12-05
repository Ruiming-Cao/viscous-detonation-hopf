import Round2uBatch1715P0
import Round2uBatch1715P1
import Round2uBatch1715P2
import Round2uBatch1715P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1715S0N1536 : Budget r1715Packed 1715 r1715Den 0 1536 96 := @join r1715Packed 1715 r1715Den 0 768 768 48 48 r1715Part0 r1715Part1
private theorem r1715S1536N1172 : Budget r1715Packed 1715 r1715Den 1536 1172 657 := @join r1715Packed 1715 r1715Den 1536 768 404 632 25 r1715Part2 r1715Part3
private theorem r1715S0N2708 : Budget r1715Packed 1715 r1715Den 0 2708 753 := @join r1715Packed 1715 r1715Den 0 1536 1172 96 657 r1715S0N1536 r1715S1536N1172
theorem r1715 : (∑ j : Row, |coeff 1715 j|) ≤ 8/10^11 :=
  close_row 1715 (p:=r1715Packed) (d:=r1715Den) (b:=753) r1715Bits r1715Scale (by decide) r1715S0N2708
#print axioms r1715
end HopfSpec.MixedReport.FrozenRows.RowBatch
