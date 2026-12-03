import Round2uBatch0556P0
import Round2uBatch0556P1
import Round2uBatch0556P2
import Round2uBatch0556P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0556S0N1536 : Budget r0556Packed 556 r0556Den 0 1536 765 := @join r0556Packed 556 r0556Den 0 768 768 189 576 r0556Part0 r0556Part1
private theorem r0556S1536N1172 : Budget r0556Packed 556 r0556Den 1536 1172 650 := @join r0556Packed 556 r0556Den 1536 768 404 625 25 r0556Part2 r0556Part3
private theorem r0556S0N2708 : Budget r0556Packed 556 r0556Den 0 2708 1415 := @join r0556Packed 556 r0556Den 0 1536 1172 765 650 r0556S0N1536 r0556S1536N1172
theorem r0556 : (∑ j : Row, |coeff 556 j|) ≤ 8/10^11 :=
  close_row 556 (p:=r0556Packed) (d:=r0556Den) (b:=1415) r0556Bits r0556Scale (by decide) r0556S0N2708
#print axioms r0556
end HopfSpec.MixedReport.FrozenRows.RowBatch
