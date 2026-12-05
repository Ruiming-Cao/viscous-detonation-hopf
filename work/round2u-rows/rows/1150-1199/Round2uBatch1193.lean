import Round2uBatch1193P0
import Round2uBatch1193P1
import Round2uBatch1193P2
import Round2uBatch1193P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1193S0N1536 : Budget r1193Packed 1193 r1193Den 0 1536 778 := @join r1193Packed 1193 r1193Den 0 768 768 48 730 r1193Part0 r1193Part1
private theorem r1193S1536N1172 : Budget r1193Packed 1193 r1193Den 1536 1172 1427 := @join r1193Packed 1193 r1193Den 1536 768 404 1402 25 r1193Part2 r1193Part3
private theorem r1193S0N2708 : Budget r1193Packed 1193 r1193Den 0 2708 2205 := @join r1193Packed 1193 r1193Den 0 1536 1172 778 1427 r1193S0N1536 r1193S1536N1172
theorem r1193 : (∑ j : Row, |coeff 1193 j|) ≤ 8/10^11 :=
  close_row 1193 (p:=r1193Packed) (d:=r1193Den) (b:=2205) r1193Bits r1193Scale (by decide) r1193S0N2708
#print axioms r1193
end HopfSpec.MixedReport.FrozenRows.RowBatch
