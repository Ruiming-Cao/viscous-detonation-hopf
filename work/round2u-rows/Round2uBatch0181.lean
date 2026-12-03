import Round2uBatch0181P0
import Round2uBatch0181P1
import Round2uBatch0181P2
import Round2uBatch0181P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0181S0N1536 : Budget r0181Packed 181 r0181Den 0 1536 2320 := @join r0181Packed 181 r0181Den 0 768 768 987 1333 r0181Part0 r0181Part1
private theorem r0181S1536N1172 : Budget r0181Packed 181 r0181Den 1536 1172 1419 := @join r0181Packed 181 r0181Den 1536 768 404 1394 25 r0181Part2 r0181Part3
private theorem r0181S0N2708 : Budget r0181Packed 181 r0181Den 0 2708 3739 := @join r0181Packed 181 r0181Den 0 1536 1172 2320 1419 r0181S0N1536 r0181S1536N1172
theorem r0181 : (∑ j : Row, |coeff 181 j|) ≤ 8/10^11 :=
  close_row 181 (p:=r0181Packed) (d:=r0181Den) (b:=3739) r0181Bits r0181Scale (by decide) r0181S0N2708
#print axioms r0181
end HopfSpec.MixedReport.FrozenRows.RowBatch
