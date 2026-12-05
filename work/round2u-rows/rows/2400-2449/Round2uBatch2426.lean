import Round2uBatch2426P0
import Round2uBatch2426P1
import Round2uBatch2426P2
import Round2uBatch2426P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2426S0N1536 : Budget r2426Packed 2426 r2426Den 0 1536 96 := @join r2426Packed 2426 r2426Den 0 768 768 48 48 r2426Part0 r2426Part1
private theorem r2426S1536N1172 : Budget r2426Packed 2426 r2426Den 1536 1172 2885 := @join r2426Packed 2426 r2426Den 1536 768 404 48 2837 r2426Part2 r2426Part3
private theorem r2426S0N2708 : Budget r2426Packed 2426 r2426Den 0 2708 2981 := @join r2426Packed 2426 r2426Den 0 1536 1172 96 2885 r2426S0N1536 r2426S1536N1172
theorem r2426 : (∑ j : Row, |coeff 2426 j|) ≤ 8/10^11 :=
  close_row 2426 (p:=r2426Packed) (d:=r2426Den) (b:=2981) r2426Bits r2426Scale (by decide) r2426S0N2708
#print axioms r2426
end HopfSpec.MixedReport.FrozenRows.RowBatch
