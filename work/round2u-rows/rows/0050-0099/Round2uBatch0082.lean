import Round2uBatch0082P0
import Round2uBatch0082P1
import Round2uBatch0082P2
import Round2uBatch0082P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0082S0N1536 : Budget r0082Packed 82 r0082Den 0 1536 4352 := @join r0082Packed 82 r0082Den 0 768 768 2110 2242 r0082Part0 r0082Part1
private theorem r0082S1536N1172 : Budget r0082Packed 82 r0082Den 1536 1172 2309 := @join r0082Packed 82 r0082Den 1536 768 404 2284 25 r0082Part2 r0082Part3
private theorem r0082S0N2708 : Budget r0082Packed 82 r0082Den 0 2708 6661 := @join r0082Packed 82 r0082Den 0 1536 1172 4352 2309 r0082S0N1536 r0082S1536N1172
theorem r0082 : (∑ j : Row, |coeff 82 j|) ≤ 8/10^11 :=
  close_row 82 (p:=r0082Packed) (d:=r0082Den) (b:=6661) r0082Bits r0082Scale (by decide) r0082S0N2708
#print axioms r0082
end HopfSpec.MixedReport.FrozenRows.RowBatch
