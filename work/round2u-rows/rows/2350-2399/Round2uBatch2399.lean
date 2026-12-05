import Round2uBatch2399P0
import Round2uBatch2399P1
import Round2uBatch2399P2
import Round2uBatch2399P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2399S0N1536 : Budget r2399Packed 2399 r2399Den 0 1536 96 := @join r2399Packed 2399 r2399Den 0 768 768 48 48 r2399Part0 r2399Part1
private theorem r2399S1536N1172 : Budget r2399Packed 2399 r2399Den 1536 1172 667 := @join r2399Packed 2399 r2399Den 1536 768 404 48 619 r2399Part2 r2399Part3
private theorem r2399S0N2708 : Budget r2399Packed 2399 r2399Den 0 2708 763 := @join r2399Packed 2399 r2399Den 0 1536 1172 96 667 r2399S0N1536 r2399S1536N1172
theorem r2399 : (∑ j : Row, |coeff 2399 j|) ≤ 8/10^11 :=
  close_row 2399 (p:=r2399Packed) (d:=r2399Den) (b:=763) r2399Bits r2399Scale (by decide) r2399S0N2708
#print axioms r2399
end HopfSpec.MixedReport.FrozenRows.RowBatch
