import Round2uBatch1616P0
import Round2uBatch1616P1
import Round2uBatch1616P2
import Round2uBatch1616P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1616S0N1536 : Budget r1616Packed 1616 r1616Den 0 1536 96 := @join r1616Packed 1616 r1616Den 0 768 768 48 48 r1616Part0 r1616Part1
private theorem r1616S1536N1172 : Budget r1616Packed 1616 r1616Den 1536 1172 538 := @join r1616Packed 1616 r1616Den 1536 768 404 513 25 r1616Part2 r1616Part3
private theorem r1616S0N2708 : Budget r1616Packed 1616 r1616Den 0 2708 634 := @join r1616Packed 1616 r1616Den 0 1536 1172 96 538 r1616S0N1536 r1616S1536N1172
theorem r1616 : (∑ j : Row, |coeff 1616 j|) ≤ 8/10^11 :=
  close_row 1616 (p:=r1616Packed) (d:=r1616Den) (b:=634) r1616Bits r1616Scale (by decide) r1616S0N2708
#print axioms r1616
end HopfSpec.MixedReport.FrozenRows.RowBatch
