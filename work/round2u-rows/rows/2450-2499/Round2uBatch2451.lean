import Round2uBatch2451P0
import Round2uBatch2451P1
import Round2uBatch2451P2
import Round2uBatch2451P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2451S0N1536 : Budget r2451Packed 2451 r2451Den 0 1536 96 := @join r2451Packed 2451 r2451Den 0 768 768 48 48 r2451Part0 r2451Part1
private theorem r2451S1536N1172 : Budget r2451Packed 2451 r2451Den 1536 1172 1579 := @join r2451Packed 2451 r2451Den 1536 768 404 48 1531 r2451Part2 r2451Part3
private theorem r2451S0N2708 : Budget r2451Packed 2451 r2451Den 0 2708 1675 := @join r2451Packed 2451 r2451Den 0 1536 1172 96 1579 r2451S0N1536 r2451S1536N1172
theorem r2451 : (∑ j : Row, |coeff 2451 j|) ≤ 8/10^11 :=
  close_row 2451 (p:=r2451Packed) (d:=r2451Den) (b:=1675) r2451Bits r2451Scale (by decide) r2451S0N2708
#print axioms r2451
end HopfSpec.MixedReport.FrozenRows.RowBatch
