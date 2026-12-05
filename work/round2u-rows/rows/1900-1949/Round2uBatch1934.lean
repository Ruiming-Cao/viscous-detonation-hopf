import Round2uBatch1934P0
import Round2uBatch1934P1
import Round2uBatch1934P2
import Round2uBatch1934P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1934S0N1536 : Budget r1934Packed 1934 r1934Den 0 1536 96 := @join r1934Packed 1934 r1934Den 0 768 768 48 48 r1934Part0 r1934Part1
private theorem r1934S1536N1172 : Budget r1934Packed 1934 r1934Den 1536 1172 1007 := @join r1934Packed 1934 r1934Den 1536 768 404 982 25 r1934Part2 r1934Part3
private theorem r1934S0N2708 : Budget r1934Packed 1934 r1934Den 0 2708 1103 := @join r1934Packed 1934 r1934Den 0 1536 1172 96 1007 r1934S0N1536 r1934S1536N1172
theorem r1934 : (∑ j : Row, |coeff 1934 j|) ≤ 8/10^11 :=
  close_row 1934 (p:=r1934Packed) (d:=r1934Den) (b:=1103) r1934Bits r1934Scale (by decide) r1934S0N2708
#print axioms r1934
end HopfSpec.MixedReport.FrozenRows.RowBatch
