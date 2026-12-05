import Round2uBatch2373P0
import Round2uBatch2373P1
import Round2uBatch2373P2
import Round2uBatch2373P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2373S0N1536 : Budget r2373Packed 2373 r2373Den 0 1536 96 := @join r2373Packed 2373 r2373Den 0 768 768 48 48 r2373Part0 r2373Part1
private theorem r2373S1536N1172 : Budget r2373Packed 2373 r2373Den 1536 1172 650 := @join r2373Packed 2373 r2373Den 1536 768 404 48 602 r2373Part2 r2373Part3
private theorem r2373S0N2708 : Budget r2373Packed 2373 r2373Den 0 2708 746 := @join r2373Packed 2373 r2373Den 0 1536 1172 96 650 r2373S0N1536 r2373S1536N1172
theorem r2373 : (∑ j : Row, |coeff 2373 j|) ≤ 8/10^11 :=
  close_row 2373 (p:=r2373Packed) (d:=r2373Den) (b:=746) r2373Bits r2373Scale (by decide) r2373S0N2708
#print axioms r2373
end HopfSpec.MixedReport.FrozenRows.RowBatch
