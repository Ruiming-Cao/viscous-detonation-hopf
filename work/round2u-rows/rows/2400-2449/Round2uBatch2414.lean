import Round2uBatch2414P0
import Round2uBatch2414P1
import Round2uBatch2414P2
import Round2uBatch2414P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2414S0N1536 : Budget r2414Packed 2414 r2414Den 0 1536 96 := @join r2414Packed 2414 r2414Den 0 768 768 48 48 r2414Part0 r2414Part1
private theorem r2414S1536N1172 : Budget r2414Packed 2414 r2414Den 1536 1172 2564 := @join r2414Packed 2414 r2414Den 1536 768 404 48 2516 r2414Part2 r2414Part3
private theorem r2414S0N2708 : Budget r2414Packed 2414 r2414Den 0 2708 2660 := @join r2414Packed 2414 r2414Den 0 1536 1172 96 2564 r2414S0N1536 r2414S1536N1172
theorem r2414 : (∑ j : Row, |coeff 2414 j|) ≤ 8/10^11 :=
  close_row 2414 (p:=r2414Packed) (d:=r2414Den) (b:=2660) r2414Bits r2414Scale (by decide) r2414S0N2708
#print axioms r2414
end HopfSpec.MixedReport.FrozenRows.RowBatch
