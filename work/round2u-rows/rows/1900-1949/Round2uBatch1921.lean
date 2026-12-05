import Round2uBatch1921P0
import Round2uBatch1921P1
import Round2uBatch1921P2
import Round2uBatch1921P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1921S0N1536 : Budget r1921Packed 1921 r1921Den 0 1536 96 := @join r1921Packed 1921 r1921Den 0 768 768 48 48 r1921Part0 r1921Part1
private theorem r1921S1536N1172 : Budget r1921Packed 1921 r1921Den 1536 1172 523 := @join r1921Packed 1921 r1921Den 1536 768 404 498 25 r1921Part2 r1921Part3
private theorem r1921S0N2708 : Budget r1921Packed 1921 r1921Den 0 2708 619 := @join r1921Packed 1921 r1921Den 0 1536 1172 96 523 r1921S0N1536 r1921S1536N1172
theorem r1921 : (∑ j : Row, |coeff 1921 j|) ≤ 8/10^11 :=
  close_row 1921 (p:=r1921Packed) (d:=r1921Den) (b:=619) r1921Bits r1921Scale (by decide) r1921S0N2708
#print axioms r1921
end HopfSpec.MixedReport.FrozenRows.RowBatch
