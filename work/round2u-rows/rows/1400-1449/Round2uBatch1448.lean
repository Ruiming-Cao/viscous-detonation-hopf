import Round2uBatch1448P0
import Round2uBatch1448P1
import Round2uBatch1448P2
import Round2uBatch1448P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1448S0N1536 : Budget r1448Packed 1448 r1448Den 0 1536 161 := @join r1448Packed 1448 r1448Den 0 768 768 48 113 r1448Part0 r1448Part1
private theorem r1448S1536N1172 : Budget r1448Packed 1448 r1448Den 1536 1172 637 := @join r1448Packed 1448 r1448Den 1536 768 404 612 25 r1448Part2 r1448Part3
private theorem r1448S0N2708 : Budget r1448Packed 1448 r1448Den 0 2708 798 := @join r1448Packed 1448 r1448Den 0 1536 1172 161 637 r1448S0N1536 r1448S1536N1172
theorem r1448 : (∑ j : Row, |coeff 1448 j|) ≤ 8/10^11 :=
  close_row 1448 (p:=r1448Packed) (d:=r1448Den) (b:=798) r1448Bits r1448Scale (by decide) r1448S0N2708
#print axioms r1448
end HopfSpec.MixedReport.FrozenRows.RowBatch
