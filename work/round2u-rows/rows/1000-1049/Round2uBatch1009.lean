import Round2uBatch1009P0
import Round2uBatch1009P1
import Round2uBatch1009P2
import Round2uBatch1009P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1009S0N1536 : Budget r1009Packed 1009 r1009Den 0 1536 1133 := @join r1009Packed 1009 r1009Den 0 768 768 48 1085 r1009Part0 r1009Part1
private theorem r1009S1536N1172 : Budget r1009Packed 1009 r1009Den 1536 1172 1388 := @join r1009Packed 1009 r1009Den 1536 768 404 1363 25 r1009Part2 r1009Part3
private theorem r1009S0N2708 : Budget r1009Packed 1009 r1009Den 0 2708 2521 := @join r1009Packed 1009 r1009Den 0 1536 1172 1133 1388 r1009S0N1536 r1009S1536N1172
theorem r1009 : (∑ j : Row, |coeff 1009 j|) ≤ 8/10^11 :=
  close_row 1009 (p:=r1009Packed) (d:=r1009Den) (b:=2521) r1009Bits r1009Scale (by decide) r1009S0N2708
#print axioms r1009
end HopfSpec.MixedReport.FrozenRows.RowBatch
