import Round2uBatch0047P0
import Round2uBatch0047P1
import Round2uBatch0047P2
import Round2uBatch0047P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0047S0N1536 : Budget r0047Packed 47 r0047Den 0 1536 1460 := @join r0047Packed 47 r0047Den 0 768 768 725 735 r0047Part0 r0047Part1
private theorem r0047S1536N1172 : Budget r0047Packed 47 r0047Den 1536 1172 780 := @join r0047Packed 47 r0047Den 1536 768 404 755 25 r0047Part2 r0047Part3
private theorem r0047S0N2708 : Budget r0047Packed 47 r0047Den 0 2708 2240 := @join r0047Packed 47 r0047Den 0 1536 1172 1460 780 r0047S0N1536 r0047S1536N1172
theorem r0047 : (∑ j : Row, |coeff 47 j|) ≤ 8/10^11 :=
  close_row 47 (p:=r0047Packed) (d:=r0047Den) (b:=2240) r0047Bits r0047Scale (by decide) r0047S0N2708
#print axioms r0047
end HopfSpec.MixedReport.FrozenRows.RowBatch
