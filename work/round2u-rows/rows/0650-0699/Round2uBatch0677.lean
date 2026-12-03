import Round2uBatch0677P0
import Round2uBatch0677P1
import Round2uBatch0677P2
import Round2uBatch0677P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0677S0N1536 : Budget r0677Packed 677 r0677Den 0 1536 1615 := @join r0677Packed 677 r0677Den 0 768 768 221 1394 r0677Part0 r0677Part1
private theorem r0677S1536N1172 : Budget r0677Packed 677 r0677Den 1536 1172 1382 := @join r0677Packed 677 r0677Den 1536 768 404 1357 25 r0677Part2 r0677Part3
private theorem r0677S0N2708 : Budget r0677Packed 677 r0677Den 0 2708 2997 := @join r0677Packed 677 r0677Den 0 1536 1172 1615 1382 r0677S0N1536 r0677S1536N1172
theorem r0677 : (∑ j : Row, |coeff 677 j|) ≤ 8/10^11 :=
  close_row 677 (p:=r0677Packed) (d:=r0677Den) (b:=2997) r0677Bits r0677Scale (by decide) r0677S0N2708
#print axioms r0677
end HopfSpec.MixedReport.FrozenRows.RowBatch
