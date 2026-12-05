import Round2uBatch2537P0
import Round2uBatch2537P1
import Round2uBatch2537P2
import Round2uBatch2537P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2537S0N1536 : Budget r2537Packed 2537 r2537Den 0 1536 96 := @join r2537Packed 2537 r2537Den 0 768 768 48 48 r2537Part0 r2537Part1
private theorem r2537S1536N1172 : Budget r2537Packed 2537 r2537Den 1536 1172 3114 := @join r2537Packed 2537 r2537Den 1536 768 404 48 3066 r2537Part2 r2537Part3
private theorem r2537S0N2708 : Budget r2537Packed 2537 r2537Den 0 2708 3210 := @join r2537Packed 2537 r2537Den 0 1536 1172 96 3114 r2537S0N1536 r2537S1536N1172
theorem r2537 : (∑ j : Row, |coeff 2537 j|) ≤ 8/10^11 :=
  close_row 2537 (p:=r2537Packed) (d:=r2537Den) (b:=3210) r2537Bits r2537Scale (by decide) r2537S0N2708
#print axioms r2537
end HopfSpec.MixedReport.FrozenRows.RowBatch
