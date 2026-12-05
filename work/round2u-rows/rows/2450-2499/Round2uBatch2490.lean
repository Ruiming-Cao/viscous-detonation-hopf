import Round2uBatch2490P0
import Round2uBatch2490P1
import Round2uBatch2490P2
import Round2uBatch2490P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2490S0N1536 : Budget r2490Packed 2490 r2490Den 0 1536 96 := @join r2490Packed 2490 r2490Den 0 768 768 48 48 r2490Part0 r2490Part1
private theorem r2490S1536N1172 : Budget r2490Packed 2490 r2490Den 1536 1172 5631 := @join r2490Packed 2490 r2490Den 1536 768 404 48 5583 r2490Part2 r2490Part3
private theorem r2490S0N2708 : Budget r2490Packed 2490 r2490Den 0 2708 5727 := @join r2490Packed 2490 r2490Den 0 1536 1172 96 5631 r2490S0N1536 r2490S1536N1172
theorem r2490 : (∑ j : Row, |coeff 2490 j|) ≤ 8/10^11 :=
  close_row 2490 (p:=r2490Packed) (d:=r2490Den) (b:=5727) r2490Bits r2490Scale (by decide) r2490S0N2708
#print axioms r2490
end HopfSpec.MixedReport.FrozenRows.RowBatch
