import Round2uBatch1176P0
import Round2uBatch1176P1
import Round2uBatch1176P2
import Round2uBatch1176P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1176S0N1536 : Budget r1176Packed 1176 r1176Den 0 1536 370 := @join r1176Packed 1176 r1176Den 0 768 768 48 322 r1176Part0 r1176Part1
private theorem r1176S1536N1172 : Budget r1176Packed 1176 r1176Den 1536 1172 650 := @join r1176Packed 1176 r1176Den 1536 768 404 625 25 r1176Part2 r1176Part3
private theorem r1176S0N2708 : Budget r1176Packed 1176 r1176Den 0 2708 1020 := @join r1176Packed 1176 r1176Den 0 1536 1172 370 650 r1176S0N1536 r1176S1536N1172
theorem r1176 : (∑ j : Row, |coeff 1176 j|) ≤ 8/10^11 :=
  close_row 1176 (p:=r1176Packed) (d:=r1176Den) (b:=1020) r1176Bits r1176Scale (by decide) r1176S0N2708
#print axioms r1176
end HopfSpec.MixedReport.FrozenRows.RowBatch
