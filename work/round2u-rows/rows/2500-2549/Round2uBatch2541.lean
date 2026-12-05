import Round2uBatch2541P0
import Round2uBatch2541P1
import Round2uBatch2541P2
import Round2uBatch2541P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2541S0N1536 : Budget r2541Packed 2541 r2541Den 0 1536 96 := @join r2541Packed 2541 r2541Den 0 768 768 48 48 r2541Part0 r2541Part1
private theorem r2541S1536N1172 : Budget r2541Packed 2541 r2541Den 1536 1172 3835 := @join r2541Packed 2541 r2541Den 1536 768 404 48 3787 r2541Part2 r2541Part3
private theorem r2541S0N2708 : Budget r2541Packed 2541 r2541Den 0 2708 3931 := @join r2541Packed 2541 r2541Den 0 1536 1172 96 3835 r2541S0N1536 r2541S1536N1172
theorem r2541 : (∑ j : Row, |coeff 2541 j|) ≤ 8/10^11 :=
  close_row 2541 (p:=r2541Packed) (d:=r2541Den) (b:=3931) r2541Bits r2541Scale (by decide) r2541S0N2708
#print axioms r2541
end HopfSpec.MixedReport.FrozenRows.RowBatch
