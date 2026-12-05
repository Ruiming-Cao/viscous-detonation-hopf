import Round2uBatch1020P0
import Round2uBatch1020P1
import Round2uBatch1020P2
import Round2uBatch1020P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1020S0N1536 : Budget r1020Packed 1020 r1020Den 0 1536 459 := @join r1020Packed 1020 r1020Den 0 768 768 48 411 r1020Part0 r1020Part1
private theorem r1020S1536N1172 : Budget r1020Packed 1020 r1020Den 1536 1172 602 := @join r1020Packed 1020 r1020Den 1536 768 404 577 25 r1020Part2 r1020Part3
private theorem r1020S0N2708 : Budget r1020Packed 1020 r1020Den 0 2708 1061 := @join r1020Packed 1020 r1020Den 0 1536 1172 459 602 r1020S0N1536 r1020S1536N1172
theorem r1020 : (∑ j : Row, |coeff 1020 j|) ≤ 8/10^11 :=
  close_row 1020 (p:=r1020Packed) (d:=r1020Den) (b:=1061) r1020Bits r1020Scale (by decide) r1020S0N2708
#print axioms r1020
end HopfSpec.MixedReport.FrozenRows.RowBatch
