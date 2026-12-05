import Round2uBatch1180P0
import Round2uBatch1180P1
import Round2uBatch1180P2
import Round2uBatch1180P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1180S0N1536 : Budget r1180Packed 1180 r1180Den 0 1536 383 := @join r1180Packed 1180 r1180Den 0 768 768 48 335 r1180Part0 r1180Part1
private theorem r1180S1536N1172 : Budget r1180Packed 1180 r1180Den 1536 1172 599 := @join r1180Packed 1180 r1180Den 1536 768 404 574 25 r1180Part2 r1180Part3
private theorem r1180S0N2708 : Budget r1180Packed 1180 r1180Den 0 2708 982 := @join r1180Packed 1180 r1180Den 0 1536 1172 383 599 r1180S0N1536 r1180S1536N1172
theorem r1180 : (∑ j : Row, |coeff 1180 j|) ≤ 8/10^11 :=
  close_row 1180 (p:=r1180Packed) (d:=r1180Den) (b:=982) r1180Bits r1180Scale (by decide) r1180S0N2708
#print axioms r1180
end HopfSpec.MixedReport.FrozenRows.RowBatch
