import Round2uBatch2507P0
import Round2uBatch2507P1
import Round2uBatch2507P2
import Round2uBatch2507P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2507S0N1536 : Budget r2507Packed 2507 r2507Den 0 1536 96 := @join r2507Packed 2507 r2507Den 0 768 768 48 48 r2507Part0 r2507Part1
private theorem r2507S1536N1172 : Budget r2507Packed 2507 r2507Den 1536 1172 1480 := @join r2507Packed 2507 r2507Den 1536 768 404 48 1432 r2507Part2 r2507Part3
private theorem r2507S0N2708 : Budget r2507Packed 2507 r2507Den 0 2708 1576 := @join r2507Packed 2507 r2507Den 0 1536 1172 96 1480 r2507S0N1536 r2507S1536N1172
theorem r2507 : (∑ j : Row, |coeff 2507 j|) ≤ 8/10^11 :=
  close_row 2507 (p:=r2507Packed) (d:=r2507Den) (b:=1576) r2507Bits r2507Scale (by decide) r2507S0N2708
#print axioms r2507
end HopfSpec.MixedReport.FrozenRows.RowBatch
