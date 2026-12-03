import Round2uBatch0074P0
import Round2uBatch0074P1
import Round2uBatch0074P2
import Round2uBatch0074P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0074S0N1536 : Budget r0074Packed 74 r0074Den 0 1536 4301 := @join r0074Packed 74 r0074Den 0 768 768 2126 2175 r0074Part0 r0074Part1
private theorem r0074S1536N1172 : Budget r0074Packed 74 r0074Den 1536 1172 2483 := @join r0074Packed 74 r0074Den 1536 768 404 2458 25 r0074Part2 r0074Part3
private theorem r0074S0N2708 : Budget r0074Packed 74 r0074Den 0 2708 6784 := @join r0074Packed 74 r0074Den 0 1536 1172 4301 2483 r0074S0N1536 r0074S1536N1172
theorem r0074 : (∑ j : Row, |coeff 74 j|) ≤ 8/10^11 :=
  close_row 74 (p:=r0074Packed) (d:=r0074Den) (b:=6784) r0074Bits r0074Scale (by decide) r0074S0N2708
#print axioms r0074
end HopfSpec.MixedReport.FrozenRows.RowBatch
