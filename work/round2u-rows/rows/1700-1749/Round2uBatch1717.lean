import Round2uBatch1717P0
import Round2uBatch1717P1
import Round2uBatch1717P2
import Round2uBatch1717P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1717S0N1536 : Budget r1717Packed 1717 r1717Den 0 1536 96 := @join r1717Packed 1717 r1717Den 0 768 768 48 48 r1717Part0 r1717Part1
private theorem r1717S1536N1172 : Budget r1717Packed 1717 r1717Den 1536 1172 1024 := @join r1717Packed 1717 r1717Den 1536 768 404 999 25 r1717Part2 r1717Part3
private theorem r1717S0N2708 : Budget r1717Packed 1717 r1717Den 0 2708 1120 := @join r1717Packed 1717 r1717Den 0 1536 1172 96 1024 r1717S0N1536 r1717S1536N1172
theorem r1717 : (∑ j : Row, |coeff 1717 j|) ≤ 8/10^11 :=
  close_row 1717 (p:=r1717Packed) (d:=r1717Den) (b:=1120) r1717Bits r1717Scale (by decide) r1717S0N2708
#print axioms r1717
end HopfSpec.MixedReport.FrozenRows.RowBatch
