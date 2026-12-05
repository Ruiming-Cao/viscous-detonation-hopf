import Round2uBatch1149P0
import Round2uBatch1149P1
import Round2uBatch1149P2
import Round2uBatch1149P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1149S0N1536 : Budget r1149Packed 1149 r1149Den 0 1536 845 := @join r1149Packed 1149 r1149Den 0 768 768 48 797 r1149Part0 r1149Part1
private theorem r1149S1536N1172 : Budget r1149Packed 1149 r1149Den 1536 1172 1467 := @join r1149Packed 1149 r1149Den 1536 768 404 1442 25 r1149Part2 r1149Part3
private theorem r1149S0N2708 : Budget r1149Packed 1149 r1149Den 0 2708 2312 := @join r1149Packed 1149 r1149Den 0 1536 1172 845 1467 r1149S0N1536 r1149S1536N1172
theorem r1149 : (∑ j : Row, |coeff 1149 j|) ≤ 8/10^11 :=
  close_row 1149 (p:=r1149Packed) (d:=r1149Den) (b:=2312) r1149Bits r1149Scale (by decide) r1149S0N2708
#print axioms r1149
end HopfSpec.MixedReport.FrozenRows.RowBatch
