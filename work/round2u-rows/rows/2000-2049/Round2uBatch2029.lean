import Round2uBatch2029P0
import Round2uBatch2029P1
import Round2uBatch2029P2
import Round2uBatch2029P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2029S0N1536 : Budget r2029Packed 2029 r2029Den 0 1536 96 := @join r2029Packed 2029 r2029Den 0 768 768 48 48 r2029Part0 r2029Part1
private theorem r2029S1536N1172 : Budget r2029Packed 2029 r2029Den 1536 1172 405 := @join r2029Packed 2029 r2029Den 1536 768 404 380 25 r2029Part2 r2029Part3
private theorem r2029S0N2708 : Budget r2029Packed 2029 r2029Den 0 2708 501 := @join r2029Packed 2029 r2029Den 0 1536 1172 96 405 r2029S0N1536 r2029S1536N1172
theorem r2029 : (∑ j : Row, |coeff 2029 j|) ≤ 8/10^11 :=
  close_row 2029 (p:=r2029Packed) (d:=r2029Den) (b:=501) r2029Bits r2029Scale (by decide) r2029S0N2708
#print axioms r2029
end HopfSpec.MixedReport.FrozenRows.RowBatch
