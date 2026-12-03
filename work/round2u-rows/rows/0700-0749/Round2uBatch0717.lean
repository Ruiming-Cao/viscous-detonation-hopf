import Round2uBatch0717P0
import Round2uBatch0717P1
import Round2uBatch0717P2
import Round2uBatch0717P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0717S0N1536 : Budget r0717Packed 717 r0717Den 0 1536 1496 := @join r0717Packed 717 r0717Den 0 768 768 159 1337 r0717Part0 r0717Part1
private theorem r0717S1536N1172 : Budget r0717Packed 717 r0717Den 1536 1172 1444 := @join r0717Packed 717 r0717Den 1536 768 404 1419 25 r0717Part2 r0717Part3
private theorem r0717S0N2708 : Budget r0717Packed 717 r0717Den 0 2708 2940 := @join r0717Packed 717 r0717Den 0 1536 1172 1496 1444 r0717S0N1536 r0717S1536N1172
theorem r0717 : (∑ j : Row, |coeff 717 j|) ≤ 8/10^11 :=
  close_row 717 (p:=r0717Packed) (d:=r0717Den) (b:=2940) r0717Bits r0717Scale (by decide) r0717S0N2708
#print axioms r0717
end HopfSpec.MixedReport.FrozenRows.RowBatch
