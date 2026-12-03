import Round2uBatch0144P0
import Round2uBatch0144P1
import Round2uBatch0144P2
import Round2uBatch0144P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0144S0N1536 : Budget r0144Packed 144 r0144Den 0 1536 1043 := @join r0144Packed 144 r0144Den 0 768 768 449 594 r0144Part0 r0144Part1
private theorem r0144S1536N1172 : Budget r0144Packed 144 r0144Den 1536 1172 582 := @join r0144Packed 144 r0144Den 1536 768 404 557 25 r0144Part2 r0144Part3
private theorem r0144S0N2708 : Budget r0144Packed 144 r0144Den 0 2708 1625 := @join r0144Packed 144 r0144Den 0 1536 1172 1043 582 r0144S0N1536 r0144S1536N1172
theorem r0144 : (∑ j : Row, |coeff 144 j|) ≤ 8/10^11 :=
  close_row 144 (p:=r0144Packed) (d:=r0144Den) (b:=1625) r0144Bits r0144Scale (by decide) r0144S0N2708
#print axioms r0144
end HopfSpec.MixedReport.FrozenRows.RowBatch
