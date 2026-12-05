import Round2uBatch1086P0
import Round2uBatch1086P1
import Round2uBatch1086P2
import Round2uBatch1086P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1086S0N1536 : Budget r1086Packed 1086 r1086Den 0 1536 1509 := @join r1086Packed 1086 r1086Den 0 768 768 48 1461 r1086Part0 r1086Part1
private theorem r1086S1536N1172 : Budget r1086Packed 1086 r1086Den 1536 1172 2403 := @join r1086Packed 1086 r1086Den 1536 768 404 2378 25 r1086Part2 r1086Part3
private theorem r1086S0N2708 : Budget r1086Packed 1086 r1086Den 0 2708 3912 := @join r1086Packed 1086 r1086Den 0 1536 1172 1509 2403 r1086S0N1536 r1086S1536N1172
theorem r1086 : (∑ j : Row, |coeff 1086 j|) ≤ 8/10^11 :=
  close_row 1086 (p:=r1086Packed) (d:=r1086Den) (b:=3912) r1086Bits r1086Scale (by decide) r1086S0N2708
#print axioms r1086
end HopfSpec.MixedReport.FrozenRows.RowBatch
