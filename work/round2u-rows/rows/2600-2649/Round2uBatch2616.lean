import Round2uBatch2616P0
import Round2uBatch2616P1
import Round2uBatch2616P2
import Round2uBatch2616P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2616S0N1536 : Budget r2616Packed 2616 r2616Den 0 1536 96 := @join r2616Packed 2616 r2616Den 0 768 768 48 48 r2616Part0 r2616Part1
private theorem r2616S1536N1172 : Budget r2616Packed 2616 r2616Den 1536 1172 427 := @join r2616Packed 2616 r2616Den 1536 768 404 48 379 r2616Part2 r2616Part3
private theorem r2616S0N2708 : Budget r2616Packed 2616 r2616Den 0 2708 523 := @join r2616Packed 2616 r2616Den 0 1536 1172 96 427 r2616S0N1536 r2616S1536N1172
theorem r2616 : (∑ j : Row, |coeff 2616 j|) ≤ 8/10^11 :=
  close_row 2616 (p:=r2616Packed) (d:=r2616Den) (b:=523) r2616Bits r2616Scale (by decide) r2616S0N2708
#print axioms r2616
end HopfSpec.MixedReport.FrozenRows.RowBatch
