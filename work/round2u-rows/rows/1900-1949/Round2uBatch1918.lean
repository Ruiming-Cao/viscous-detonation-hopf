import Round2uBatch1918P0
import Round2uBatch1918P1
import Round2uBatch1918P2
import Round2uBatch1918P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1918S0N1536 : Budget r1918Packed 1918 r1918Den 0 1536 96 := @join r1918Packed 1918 r1918Den 0 768 768 48 48 r1918Part0 r1918Part1
private theorem r1918S1536N1172 : Budget r1918Packed 1918 r1918Den 1536 1172 927 := @join r1918Packed 1918 r1918Den 1536 768 404 902 25 r1918Part2 r1918Part3
private theorem r1918S0N2708 : Budget r1918Packed 1918 r1918Den 0 2708 1023 := @join r1918Packed 1918 r1918Den 0 1536 1172 96 927 r1918S0N1536 r1918S1536N1172
theorem r1918 : (∑ j : Row, |coeff 1918 j|) ≤ 8/10^11 :=
  close_row 1918 (p:=r1918Packed) (d:=r1918Den) (b:=1023) r1918Bits r1918Scale (by decide) r1918S0N2708
#print axioms r1918
end HopfSpec.MixedReport.FrozenRows.RowBatch
