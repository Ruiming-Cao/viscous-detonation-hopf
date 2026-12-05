import Round2uBatch2409P0
import Round2uBatch2409P1
import Round2uBatch2409P2
import Round2uBatch2409P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2409S0N1536 : Budget r2409Packed 2409 r2409Den 0 1536 96 := @join r2409Packed 2409 r2409Den 0 768 768 48 48 r2409Part0 r2409Part1
private theorem r2409S1536N1172 : Budget r2409Packed 2409 r2409Den 1536 1172 1246 := @join r2409Packed 2409 r2409Den 1536 768 404 48 1198 r2409Part2 r2409Part3
private theorem r2409S0N2708 : Budget r2409Packed 2409 r2409Den 0 2708 1342 := @join r2409Packed 2409 r2409Den 0 1536 1172 96 1246 r2409S0N1536 r2409S1536N1172
theorem r2409 : (∑ j : Row, |coeff 2409 j|) ≤ 8/10^11 :=
  close_row 2409 (p:=r2409Packed) (d:=r2409Den) (b:=1342) r2409Bits r2409Scale (by decide) r2409S0N2708
#print axioms r2409
end HopfSpec.MixedReport.FrozenRows.RowBatch
