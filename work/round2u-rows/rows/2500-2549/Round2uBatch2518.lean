import Round2uBatch2518P0
import Round2uBatch2518P1
import Round2uBatch2518P2
import Round2uBatch2518P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2518S0N1536 : Budget r2518Packed 2518 r2518Den 0 1536 96 := @join r2518Packed 2518 r2518Den 0 768 768 48 48 r2518Part0 r2518Part1
private theorem r2518S1536N1172 : Budget r2518Packed 2518 r2518Den 1536 1172 6300 := @join r2518Packed 2518 r2518Den 1536 768 404 48 6252 r2518Part2 r2518Part3
private theorem r2518S0N2708 : Budget r2518Packed 2518 r2518Den 0 2708 6396 := @join r2518Packed 2518 r2518Den 0 1536 1172 96 6300 r2518S0N1536 r2518S1536N1172
theorem r2518 : (∑ j : Row, |coeff 2518 j|) ≤ 8/10^11 :=
  close_row 2518 (p:=r2518Packed) (d:=r2518Den) (b:=6396) r2518Bits r2518Scale (by decide) r2518S0N2708
#print axioms r2518
end HopfSpec.MixedReport.FrozenRows.RowBatch
