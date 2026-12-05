import Round2uBatch2005P0
import Round2uBatch2005P1
import Round2uBatch2005P2
import Round2uBatch2005P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2005S0N1536 : Budget r2005Packed 2005 r2005Den 0 1536 96 := @join r2005Packed 2005 r2005Den 0 768 768 48 48 r2005Part0 r2005Part1
private theorem r2005S1536N1172 : Budget r2005Packed 2005 r2005Den 1536 1172 453 := @join r2005Packed 2005 r2005Den 1536 768 404 428 25 r2005Part2 r2005Part3
private theorem r2005S0N2708 : Budget r2005Packed 2005 r2005Den 0 2708 549 := @join r2005Packed 2005 r2005Den 0 1536 1172 96 453 r2005S0N1536 r2005S1536N1172
theorem r2005 : (∑ j : Row, |coeff 2005 j|) ≤ 8/10^11 :=
  close_row 2005 (p:=r2005Packed) (d:=r2005Den) (b:=549) r2005Bits r2005Scale (by decide) r2005S0N2708
#print axioms r2005
end HopfSpec.MixedReport.FrozenRows.RowBatch
