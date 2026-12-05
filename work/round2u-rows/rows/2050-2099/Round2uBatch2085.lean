import Round2uBatch2085P0
import Round2uBatch2085P1
import Round2uBatch2085P2
import Round2uBatch2085P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2085S0N1536 : Budget r2085Packed 2085 r2085Den 0 1536 96 := @join r2085Packed 2085 r2085Den 0 768 768 48 48 r2085Part0 r2085Part1
private theorem r2085S1536N1172 : Budget r2085Packed 2085 r2085Den 1536 1172 294 := @join r2085Packed 2085 r2085Den 1536 768 404 269 25 r2085Part2 r2085Part3
private theorem r2085S0N2708 : Budget r2085Packed 2085 r2085Den 0 2708 390 := @join r2085Packed 2085 r2085Den 0 1536 1172 96 294 r2085S0N1536 r2085S1536N1172
theorem r2085 : (∑ j : Row, |coeff 2085 j|) ≤ 8/10^11 :=
  close_row 2085 (p:=r2085Packed) (d:=r2085Den) (b:=390) r2085Bits r2085Scale (by decide) r2085S0N2708
#print axioms r2085
end HopfSpec.MixedReport.FrozenRows.RowBatch
