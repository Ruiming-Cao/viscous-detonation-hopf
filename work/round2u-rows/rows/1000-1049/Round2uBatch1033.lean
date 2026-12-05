import Round2uBatch1033P0
import Round2uBatch1033P1
import Round2uBatch1033P2
import Round2uBatch1033P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1033S0N1536 : Budget r1033Packed 1033 r1033Den 0 1536 1015 := @join r1033Packed 1033 r1033Den 0 768 768 48 967 r1033Part0 r1033Part1
private theorem r1033S1536N1172 : Budget r1033Packed 1033 r1033Den 1536 1172 1393 := @join r1033Packed 1033 r1033Den 1536 768 404 1368 25 r1033Part2 r1033Part3
private theorem r1033S0N2708 : Budget r1033Packed 1033 r1033Den 0 2708 2408 := @join r1033Packed 1033 r1033Den 0 1536 1172 1015 1393 r1033S0N1536 r1033S1536N1172
theorem r1033 : (∑ j : Row, |coeff 1033 j|) ≤ 8/10^11 :=
  close_row 1033 (p:=r1033Packed) (d:=r1033Den) (b:=2408) r1033Bits r1033Scale (by decide) r1033S0N2708
#print axioms r1033
end HopfSpec.MixedReport.FrozenRows.RowBatch
