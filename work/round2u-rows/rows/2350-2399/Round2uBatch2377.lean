import Round2uBatch2377P0
import Round2uBatch2377P1
import Round2uBatch2377P2
import Round2uBatch2377P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2377S0N1536 : Budget r2377Packed 2377 r2377Den 0 1536 96 := @join r2377Packed 2377 r2377Den 0 768 768 48 48 r2377Part0 r2377Part1
private theorem r2377S1536N1172 : Budget r2377Packed 2377 r2377Den 1536 1172 762 := @join r2377Packed 2377 r2377Den 1536 768 404 48 714 r2377Part2 r2377Part3
private theorem r2377S0N2708 : Budget r2377Packed 2377 r2377Den 0 2708 858 := @join r2377Packed 2377 r2377Den 0 1536 1172 96 762 r2377S0N1536 r2377S1536N1172
theorem r2377 : (∑ j : Row, |coeff 2377 j|) ≤ 8/10^11 :=
  close_row 2377 (p:=r2377Packed) (d:=r2377Den) (b:=858) r2377Bits r2377Scale (by decide) r2377S0N2708
#print axioms r2377
end HopfSpec.MixedReport.FrozenRows.RowBatch
