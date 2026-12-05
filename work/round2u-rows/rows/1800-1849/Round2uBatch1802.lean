import Round2uBatch1802P0
import Round2uBatch1802P1
import Round2uBatch1802P2
import Round2uBatch1802P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1802S0N1536 : Budget r1802Packed 1802 r1802Den 0 1536 96 := @join r1802Packed 1802 r1802Den 0 768 768 48 48 r1802Part0 r1802Part1
private theorem r1802S1536N1172 : Budget r1802Packed 1802 r1802Den 1536 1172 1536 := @join r1802Packed 1802 r1802Den 1536 768 404 1511 25 r1802Part2 r1802Part3
private theorem r1802S0N2708 : Budget r1802Packed 1802 r1802Den 0 2708 1632 := @join r1802Packed 1802 r1802Den 0 1536 1172 96 1536 r1802S0N1536 r1802S1536N1172
theorem r1802 : (∑ j : Row, |coeff 1802 j|) ≤ 8/10^11 :=
  close_row 1802 (p:=r1802Packed) (d:=r1802Den) (b:=1632) r1802Bits r1802Scale (by decide) r1802S0N2708
#print axioms r1802
end HopfSpec.MixedReport.FrozenRows.RowBatch
