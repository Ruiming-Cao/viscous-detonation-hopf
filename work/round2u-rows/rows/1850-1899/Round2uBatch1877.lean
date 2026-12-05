import Round2uBatch1877P0
import Round2uBatch1877P1
import Round2uBatch1877P2
import Round2uBatch1877P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1877S0N1536 : Budget r1877Packed 1877 r1877Den 0 1536 96 := @join r1877Packed 1877 r1877Den 0 768 768 48 48 r1877Part0 r1877Part1
private theorem r1877S1536N1172 : Budget r1877Packed 1877 r1877Den 1536 1172 731 := @join r1877Packed 1877 r1877Den 1536 768 404 706 25 r1877Part2 r1877Part3
private theorem r1877S0N2708 : Budget r1877Packed 1877 r1877Den 0 2708 827 := @join r1877Packed 1877 r1877Den 0 1536 1172 96 731 r1877S0N1536 r1877S1536N1172
theorem r1877 : (∑ j : Row, |coeff 1877 j|) ≤ 8/10^11 :=
  close_row 1877 (p:=r1877Packed) (d:=r1877Den) (b:=827) r1877Bits r1877Scale (by decide) r1877S0N2708
#print axioms r1877
end HopfSpec.MixedReport.FrozenRows.RowBatch
