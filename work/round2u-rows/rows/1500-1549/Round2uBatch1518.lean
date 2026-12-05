import Round2uBatch1518P0
import Round2uBatch1518P1
import Round2uBatch1518P2
import Round2uBatch1518P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1518S0N1536 : Budget r1518Packed 1518 r1518Den 0 1536 193 := @join r1518Packed 1518 r1518Den 0 768 768 48 145 r1518Part0 r1518Part1
private theorem r1518S1536N1172 : Budget r1518Packed 1518 r1518Den 1536 1172 2460 := @join r1518Packed 1518 r1518Den 1536 768 404 2434 26 r1518Part2 r1518Part3
private theorem r1518S0N2708 : Budget r1518Packed 1518 r1518Den 0 2708 2653 := @join r1518Packed 1518 r1518Den 0 1536 1172 193 2460 r1518S0N1536 r1518S1536N1172
theorem r1518 : (∑ j : Row, |coeff 1518 j|) ≤ 8/10^11 :=
  close_row 1518 (p:=r1518Packed) (d:=r1518Den) (b:=2653) r1518Bits r1518Scale (by decide) r1518S0N2708
#print axioms r1518
end HopfSpec.MixedReport.FrozenRows.RowBatch
