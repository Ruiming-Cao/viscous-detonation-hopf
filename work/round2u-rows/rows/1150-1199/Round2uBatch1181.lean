import Round2uBatch1181P0
import Round2uBatch1181P1
import Round2uBatch1181P2
import Round2uBatch1181P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1181S0N1536 : Budget r1181Packed 1181 r1181Den 0 1536 818 := @join r1181Packed 1181 r1181Den 0 768 768 48 770 r1181Part0 r1181Part1
private theorem r1181S1536N1172 : Budget r1181Packed 1181 r1181Den 1536 1172 1405 := @join r1181Packed 1181 r1181Den 1536 768 404 1380 25 r1181Part2 r1181Part3
private theorem r1181S0N2708 : Budget r1181Packed 1181 r1181Den 0 2708 2223 := @join r1181Packed 1181 r1181Den 0 1536 1172 818 1405 r1181S0N1536 r1181S1536N1172
theorem r1181 : (∑ j : Row, |coeff 1181 j|) ≤ 8/10^11 :=
  close_row 1181 (p:=r1181Packed) (d:=r1181Den) (b:=2223) r1181Bits r1181Scale (by decide) r1181S0N2708
#print axioms r1181
end HopfSpec.MixedReport.FrozenRows.RowBatch
