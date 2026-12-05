import Round2uBatch2516P0
import Round2uBatch2516P1
import Round2uBatch2516P2
import Round2uBatch2516P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2516S0N1536 : Budget r2516Packed 2516 r2516Den 0 1536 96 := @join r2516Packed 2516 r2516Den 0 768 768 48 48 r2516Part0 r2516Part1
private theorem r2516S1536N1172 : Budget r2516Packed 2516 r2516Den 1536 1172 1058 := @join r2516Packed 2516 r2516Den 1536 768 404 48 1010 r2516Part2 r2516Part3
private theorem r2516S0N2708 : Budget r2516Packed 2516 r2516Den 0 2708 1154 := @join r2516Packed 2516 r2516Den 0 1536 1172 96 1058 r2516S0N1536 r2516S1536N1172
theorem r2516 : (∑ j : Row, |coeff 2516 j|) ≤ 8/10^11 :=
  close_row 2516 (p:=r2516Packed) (d:=r2516Den) (b:=1154) r2516Bits r2516Scale (by decide) r2516S0N2708
#print axioms r2516
end HopfSpec.MixedReport.FrozenRows.RowBatch
