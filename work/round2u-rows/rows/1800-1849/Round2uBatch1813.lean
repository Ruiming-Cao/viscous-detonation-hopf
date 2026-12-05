import Round2uBatch1813P0
import Round2uBatch1813P1
import Round2uBatch1813P2
import Round2uBatch1813P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1813S0N1536 : Budget r1813Packed 1813 r1813Den 0 1536 96 := @join r1813Packed 1813 r1813Den 0 768 768 48 48 r1813Part0 r1813Part1
private theorem r1813S1536N1172 : Budget r1813Packed 1813 r1813Den 1536 1172 907 := @join r1813Packed 1813 r1813Den 1536 768 404 882 25 r1813Part2 r1813Part3
private theorem r1813S0N2708 : Budget r1813Packed 1813 r1813Den 0 2708 1003 := @join r1813Packed 1813 r1813Den 0 1536 1172 96 907 r1813S0N1536 r1813S1536N1172
theorem r1813 : (∑ j : Row, |coeff 1813 j|) ≤ 8/10^11 :=
  close_row 1813 (p:=r1813Packed) (d:=r1813Den) (b:=1003) r1813Bits r1813Scale (by decide) r1813S0N2708
#print axioms r1813
end HopfSpec.MixedReport.FrozenRows.RowBatch
