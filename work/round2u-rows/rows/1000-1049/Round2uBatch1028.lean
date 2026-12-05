import Round2uBatch1028P0
import Round2uBatch1028P1
import Round2uBatch1028P2
import Round2uBatch1028P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1028S0N1536 : Budget r1028Packed 1028 r1028Den 0 1536 468 := @join r1028Packed 1028 r1028Den 0 768 768 48 420 r1028Part0 r1028Part1
private theorem r1028S1536N1172 : Budget r1028Packed 1028 r1028Den 1536 1172 608 := @join r1028Packed 1028 r1028Den 1536 768 404 583 25 r1028Part2 r1028Part3
private theorem r1028S0N2708 : Budget r1028Packed 1028 r1028Den 0 2708 1076 := @join r1028Packed 1028 r1028Den 0 1536 1172 468 608 r1028S0N1536 r1028S1536N1172
theorem r1028 : (∑ j : Row, |coeff 1028 j|) ≤ 8/10^11 :=
  close_row 1028 (p:=r1028Packed) (d:=r1028Den) (b:=1076) r1028Bits r1028Scale (by decide) r1028S0N2708
#print axioms r1028
end HopfSpec.MixedReport.FrozenRows.RowBatch
