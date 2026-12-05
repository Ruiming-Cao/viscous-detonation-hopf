import Round2uBatch2181P0
import Round2uBatch2181P1
import Round2uBatch2181P2
import Round2uBatch2181P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2181S0N1536 : Budget r2181Packed 2181 r2181Den 0 1536 96 := @join r2181Packed 2181 r2181Den 0 768 768 48 48 r2181Part0 r2181Part1
private theorem r2181S1536N1172 : Budget r2181Packed 2181 r2181Den 1536 1172 160 := @join r2181Packed 2181 r2181Den 1536 768 404 135 25 r2181Part2 r2181Part3
private theorem r2181S0N2708 : Budget r2181Packed 2181 r2181Den 0 2708 256 := @join r2181Packed 2181 r2181Den 0 1536 1172 96 160 r2181S0N1536 r2181S1536N1172
theorem r2181 : (∑ j : Row, |coeff 2181 j|) ≤ 8/10^11 :=
  close_row 2181 (p:=r2181Packed) (d:=r2181Den) (b:=256) r2181Bits r2181Scale (by decide) r2181S0N2708
#print axioms r2181
end HopfSpec.MixedReport.FrozenRows.RowBatch
