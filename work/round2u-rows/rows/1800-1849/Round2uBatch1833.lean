import Round2uBatch1833P0
import Round2uBatch1833P1
import Round2uBatch1833P2
import Round2uBatch1833P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1833S0N1536 : Budget r1833Packed 1833 r1833Den 0 1536 96 := @join r1833Packed 1833 r1833Den 0 768 768 48 48 r1833Part0 r1833Part1
private theorem r1833S1536N1172 : Budget r1833Packed 1833 r1833Den 1536 1172 809 := @join r1833Packed 1833 r1833Den 1536 768 404 784 25 r1833Part2 r1833Part3
private theorem r1833S0N2708 : Budget r1833Packed 1833 r1833Den 0 2708 905 := @join r1833Packed 1833 r1833Den 0 1536 1172 96 809 r1833S0N1536 r1833S1536N1172
theorem r1833 : (∑ j : Row, |coeff 1833 j|) ≤ 8/10^11 :=
  close_row 1833 (p:=r1833Packed) (d:=r1833Den) (b:=905) r1833Bits r1833Scale (by decide) r1833S0N2708
#print axioms r1833
end HopfSpec.MixedReport.FrozenRows.RowBatch
