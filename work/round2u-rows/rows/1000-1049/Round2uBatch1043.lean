import Round2uBatch1043P0
import Round2uBatch1043P1
import Round2uBatch1043P2
import Round2uBatch1043P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1043S0N1536 : Budget r1043Packed 1043 r1043Den 0 1536 610 := @join r1043Packed 1043 r1043Den 0 768 768 48 562 r1043Part0 r1043Part1
private theorem r1043S1536N1172 : Budget r1043Packed 1043 r1043Den 1536 1172 836 := @join r1043Packed 1043 r1043Den 1536 768 404 811 25 r1043Part2 r1043Part3
private theorem r1043S0N2708 : Budget r1043Packed 1043 r1043Den 0 2708 1446 := @join r1043Packed 1043 r1043Den 0 1536 1172 610 836 r1043S0N1536 r1043S1536N1172
theorem r1043 : (∑ j : Row, |coeff 1043 j|) ≤ 8/10^11 :=
  close_row 1043 (p:=r1043Packed) (d:=r1043Den) (b:=1446) r1043Bits r1043Scale (by decide) r1043S0N2708
#print axioms r1043
end HopfSpec.MixedReport.FrozenRows.RowBatch
