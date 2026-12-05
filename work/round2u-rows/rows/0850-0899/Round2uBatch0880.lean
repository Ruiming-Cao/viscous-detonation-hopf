import Round2uBatch0880P0
import Round2uBatch0880P1
import Round2uBatch0880P2
import Round2uBatch0880P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0880S0N1536 : Budget r0880Packed 880 r0880Den 0 1536 554 := @join r0880Packed 880 r0880Den 0 768 768 48 506 r0880Part0 r0880Part1
private theorem r0880S1536N1172 : Budget r0880Packed 880 r0880Den 1536 1172 604 := @join r0880Packed 880 r0880Den 1536 768 404 579 25 r0880Part2 r0880Part3
private theorem r0880S0N2708 : Budget r0880Packed 880 r0880Den 0 2708 1158 := @join r0880Packed 880 r0880Den 0 1536 1172 554 604 r0880S0N1536 r0880S1536N1172
theorem r0880 : (∑ j : Row, |coeff 880 j|) ≤ 8/10^11 :=
  close_row 880 (p:=r0880Packed) (d:=r0880Den) (b:=1158) r0880Bits r0880Scale (by decide) r0880S0N2708
#print axioms r0880
end HopfSpec.MixedReport.FrozenRows.RowBatch
