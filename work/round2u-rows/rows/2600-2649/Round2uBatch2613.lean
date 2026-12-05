import Round2uBatch2613P0
import Round2uBatch2613P1
import Round2uBatch2613P2
import Round2uBatch2613P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2613S0N1536 : Budget r2613Packed 2613 r2613Den 0 1536 96 := @join r2613Packed 2613 r2613Den 0 768 768 48 48 r2613Part0 r2613Part1
private theorem r2613S1536N1172 : Budget r2613Packed 2613 r2613Den 1536 1172 1917 := @join r2613Packed 2613 r2613Den 1536 768 404 48 1869 r2613Part2 r2613Part3
private theorem r2613S0N2708 : Budget r2613Packed 2613 r2613Den 0 2708 2013 := @join r2613Packed 2613 r2613Den 0 1536 1172 96 1917 r2613S0N1536 r2613S1536N1172
theorem r2613 : (∑ j : Row, |coeff 2613 j|) ≤ 8/10^11 :=
  close_row 2613 (p:=r2613Packed) (d:=r2613Den) (b:=2013) r2613Bits r2613Scale (by decide) r2613S0N2708
#print axioms r2613
end HopfSpec.MixedReport.FrozenRows.RowBatch
