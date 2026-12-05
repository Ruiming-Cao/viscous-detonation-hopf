import Round2uBatch1843P0
import Round2uBatch1843P1
import Round2uBatch1843P2
import Round2uBatch1843P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1843S0N1536 : Budget r1843Packed 1843 r1843Den 0 1536 96 := @join r1843Packed 1843 r1843Den 0 768 768 48 48 r1843Part0 r1843Part1
private theorem r1843S1536N1172 : Budget r1843Packed 1843 r1843Den 1536 1172 514 := @join r1843Packed 1843 r1843Den 1536 768 404 489 25 r1843Part2 r1843Part3
private theorem r1843S0N2708 : Budget r1843Packed 1843 r1843Den 0 2708 610 := @join r1843Packed 1843 r1843Den 0 1536 1172 96 514 r1843S0N1536 r1843S1536N1172
theorem r1843 : (∑ j : Row, |coeff 1843 j|) ≤ 8/10^11 :=
  close_row 1843 (p:=r1843Packed) (d:=r1843Den) (b:=610) r1843Bits r1843Scale (by decide) r1843S0N2708
#print axioms r1843
end HopfSpec.MixedReport.FrozenRows.RowBatch
