import Round2uBatch1870P0
import Round2uBatch1870P1
import Round2uBatch1870P2
import Round2uBatch1870P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1870S0N1536 : Budget r1870Packed 1870 r1870Den 0 1536 96 := @join r1870Packed 1870 r1870Den 0 768 768 48 48 r1870Part0 r1870Part1
private theorem r1870S1536N1172 : Budget r1870Packed 1870 r1870Den 1536 1172 1231 := @join r1870Packed 1870 r1870Den 1536 768 404 1206 25 r1870Part2 r1870Part3
private theorem r1870S0N2708 : Budget r1870Packed 1870 r1870Den 0 2708 1327 := @join r1870Packed 1870 r1870Den 0 1536 1172 96 1231 r1870S0N1536 r1870S1536N1172
theorem r1870 : (∑ j : Row, |coeff 1870 j|) ≤ 8/10^11 :=
  close_row 1870 (p:=r1870Packed) (d:=r1870Den) (b:=1327) r1870Bits r1870Scale (by decide) r1870S0N2708
#print axioms r1870
end HopfSpec.MixedReport.FrozenRows.RowBatch
