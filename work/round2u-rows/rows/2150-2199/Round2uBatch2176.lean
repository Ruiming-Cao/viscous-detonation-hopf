import Round2uBatch2176P0
import Round2uBatch2176P1
import Round2uBatch2176P2
import Round2uBatch2176P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2176S0N1536 : Budget r2176Packed 2176 r2176Den 0 1536 96 := @join r2176Packed 2176 r2176Den 0 768 768 48 48 r2176Part0 r2176Part1
private theorem r2176S1536N1172 : Budget r2176Packed 2176 r2176Den 1536 1172 100 := @join r2176Packed 2176 r2176Den 1536 768 404 75 25 r2176Part2 r2176Part3
private theorem r2176S0N2708 : Budget r2176Packed 2176 r2176Den 0 2708 196 := @join r2176Packed 2176 r2176Den 0 1536 1172 96 100 r2176S0N1536 r2176S1536N1172
theorem r2176 : (∑ j : Row, |coeff 2176 j|) ≤ 8/10^11 :=
  close_row 2176 (p:=r2176Packed) (d:=r2176Den) (b:=196) r2176Bits r2176Scale (by decide) r2176S0N2708
#print axioms r2176
end HopfSpec.MixedReport.FrozenRows.RowBatch
