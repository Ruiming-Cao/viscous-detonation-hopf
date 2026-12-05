import Round2uBatch1619P0
import Round2uBatch1619P1
import Round2uBatch1619P2
import Round2uBatch1619P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1619S0N1536 : Budget r1619Packed 1619 r1619Den 0 1536 96 := @join r1619Packed 1619 r1619Den 0 768 768 48 48 r1619Part0 r1619Part1
private theorem r1619S1536N1172 : Budget r1619Packed 1619 r1619Den 1536 1172 746 := @join r1619Packed 1619 r1619Den 1536 768 404 721 25 r1619Part2 r1619Part3
private theorem r1619S0N2708 : Budget r1619Packed 1619 r1619Den 0 2708 842 := @join r1619Packed 1619 r1619Den 0 1536 1172 96 746 r1619S0N1536 r1619S1536N1172
theorem r1619 : (∑ j : Row, |coeff 1619 j|) ≤ 8/10^11 :=
  close_row 1619 (p:=r1619Packed) (d:=r1619Den) (b:=842) r1619Bits r1619Scale (by decide) r1619S0N2708
#print axioms r1619
end HopfSpec.MixedReport.FrozenRows.RowBatch
