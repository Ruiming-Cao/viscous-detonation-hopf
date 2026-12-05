import Round2uBatch2567P0
import Round2uBatch2567P1
import Round2uBatch2567P2
import Round2uBatch2567P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2567S0N1536 : Budget r2567Packed 2567 r2567Den 0 1536 96 := @join r2567Packed 2567 r2567Den 0 768 768 48 48 r2567Part0 r2567Part1
private theorem r2567S1536N1172 : Budget r2567Packed 2567 r2567Den 1536 1172 513 := @join r2567Packed 2567 r2567Den 1536 768 404 48 465 r2567Part2 r2567Part3
private theorem r2567S0N2708 : Budget r2567Packed 2567 r2567Den 0 2708 609 := @join r2567Packed 2567 r2567Den 0 1536 1172 96 513 r2567S0N1536 r2567S1536N1172
theorem r2567 : (∑ j : Row, |coeff 2567 j|) ≤ 8/10^11 :=
  close_row 2567 (p:=r2567Packed) (d:=r2567Den) (b:=609) r2567Bits r2567Scale (by decide) r2567S0N2708
#print axioms r2567
end HopfSpec.MixedReport.FrozenRows.RowBatch
