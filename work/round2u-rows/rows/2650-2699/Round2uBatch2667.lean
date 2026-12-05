import Round2uBatch2667P0
import Round2uBatch2667P1
import Round2uBatch2667P2
import Round2uBatch2667P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2667S0N1536 : Budget r2667Packed 2667 r2667Den 0 1536 96 := @join r2667Packed 2667 r2667Den 0 768 768 48 48 r2667Part0 r2667Part1
private theorem r2667S1536N1172 : Budget r2667Packed 2667 r2667Den 1536 1172 1128 := @join r2667Packed 2667 r2667Den 1536 768 404 48 1080 r2667Part2 r2667Part3
private theorem r2667S0N2708 : Budget r2667Packed 2667 r2667Den 0 2708 1224 := @join r2667Packed 2667 r2667Den 0 1536 1172 96 1128 r2667S0N1536 r2667S1536N1172
theorem r2667 : (∑ j : Row, |coeff 2667 j|) ≤ 8/10^11 :=
  close_row 2667 (p:=r2667Packed) (d:=r2667Den) (b:=1224) r2667Bits r2667Scale (by decide) r2667S0N2708
#print axioms r2667
end HopfSpec.MixedReport.FrozenRows.RowBatch
