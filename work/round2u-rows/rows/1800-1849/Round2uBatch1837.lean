import Round2uBatch1837P0
import Round2uBatch1837P1
import Round2uBatch1837P2
import Round2uBatch1837P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1837S0N1536 : Budget r1837Packed 1837 r1837Den 0 1536 96 := @join r1837Packed 1837 r1837Den 0 768 768 48 48 r1837Part0 r1837Part1
private theorem r1837S1536N1172 : Budget r1837Packed 1837 r1837Den 1536 1172 804 := @join r1837Packed 1837 r1837Den 1536 768 404 779 25 r1837Part2 r1837Part3
private theorem r1837S0N2708 : Budget r1837Packed 1837 r1837Den 0 2708 900 := @join r1837Packed 1837 r1837Den 0 1536 1172 96 804 r1837S0N1536 r1837S1536N1172
theorem r1837 : (∑ j : Row, |coeff 1837 j|) ≤ 8/10^11 :=
  close_row 1837 (p:=r1837Packed) (d:=r1837Den) (b:=900) r1837Bits r1837Scale (by decide) r1837S0N2708
#print axioms r1837
end HopfSpec.MixedReport.FrozenRows.RowBatch
