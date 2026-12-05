import Round2uBatch1469P0
import Round2uBatch1469P1
import Round2uBatch1469P2
import Round2uBatch1469P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1469S0N1536 : Budget r1469Packed 1469 r1469Den 0 1536 246 := @join r1469Packed 1469 r1469Den 0 768 768 48 198 r1469Part0 r1469Part1
private theorem r1469S1536N1172 : Budget r1469Packed 1469 r1469Den 1536 1172 1341 := @join r1469Packed 1469 r1469Den 1536 768 404 1316 25 r1469Part2 r1469Part3
private theorem r1469S0N2708 : Budget r1469Packed 1469 r1469Den 0 2708 1587 := @join r1469Packed 1469 r1469Den 0 1536 1172 246 1341 r1469S0N1536 r1469S1536N1172
theorem r1469 : (∑ j : Row, |coeff 1469 j|) ≤ 8/10^11 :=
  close_row 1469 (p:=r1469Packed) (d:=r1469Den) (b:=1587) r1469Bits r1469Scale (by decide) r1469S0N2708
#print axioms r1469
end HopfSpec.MixedReport.FrozenRows.RowBatch
