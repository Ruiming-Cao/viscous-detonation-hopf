import Round2uBatch1935P0
import Round2uBatch1935P1
import Round2uBatch1935P2
import Round2uBatch1935P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1935S0N1536 : Budget r1935Packed 1935 r1935Den 0 1536 96 := @join r1935Packed 1935 r1935Den 0 768 768 48 48 r1935Part0 r1935Part1
private theorem r1935S1536N1172 : Budget r1935Packed 1935 r1935Den 1536 1172 379 := @join r1935Packed 1935 r1935Den 1536 768 404 354 25 r1935Part2 r1935Part3
private theorem r1935S0N2708 : Budget r1935Packed 1935 r1935Den 0 2708 475 := @join r1935Packed 1935 r1935Den 0 1536 1172 96 379 r1935S0N1536 r1935S1536N1172
theorem r1935 : (∑ j : Row, |coeff 1935 j|) ≤ 8/10^11 :=
  close_row 1935 (p:=r1935Packed) (d:=r1935Den) (b:=475) r1935Bits r1935Scale (by decide) r1935S0N2708
#print axioms r1935
end HopfSpec.MixedReport.FrozenRows.RowBatch
