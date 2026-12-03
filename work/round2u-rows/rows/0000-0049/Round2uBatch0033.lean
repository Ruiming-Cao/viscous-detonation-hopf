import Round2uBatch0033P0
import Round2uBatch0033P1
import Round2uBatch0033P2
import Round2uBatch0033P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0033S0N1536 : Budget r0033Packed 33 r0033Den 0 1536 2446 := @join r0033Packed 33 r0033Den 0 768 768 1215 1231 r0033Part0 r0033Part1
private theorem r0033S1536N1172 : Budget r0033Packed 33 r0033Den 1536 1172 1407 := @join r0033Packed 33 r0033Den 1536 768 404 1382 25 r0033Part2 r0033Part3
private theorem r0033S0N2708 : Budget r0033Packed 33 r0033Den 0 2708 3853 := @join r0033Packed 33 r0033Den 0 1536 1172 2446 1407 r0033S0N1536 r0033S1536N1172
theorem r0033 : (∑ j : Row, |coeff 33 j|) ≤ 8/10^11 :=
  close_row 33 (p:=r0033Packed) (d:=r0033Den) (b:=3853) r0033Bits r0033Scale (by decide) r0033S0N2708
#print axioms r0033
end HopfSpec.MixedReport.FrozenRows.RowBatch
