import Round2uBatch1556P0
import Round2uBatch1556P1
import Round2uBatch1556P2
import Round2uBatch1556P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1556S0N1536 : Budget r1556Packed 1556 r1556Den 0 1536 96 := @join r1556Packed 1556 r1556Den 0 768 768 48 48 r1556Part0 r1556Part1
private theorem r1556S1536N1172 : Budget r1556Packed 1556 r1556Den 1536 1172 604 := @join r1556Packed 1556 r1556Den 1536 768 404 579 25 r1556Part2 r1556Part3
private theorem r1556S0N2708 : Budget r1556Packed 1556 r1556Den 0 2708 700 := @join r1556Packed 1556 r1556Den 0 1536 1172 96 604 r1556S0N1536 r1556S1536N1172
theorem r1556 : (∑ j : Row, |coeff 1556 j|) ≤ 8/10^11 :=
  close_row 1556 (p:=r1556Packed) (d:=r1556Den) (b:=700) r1556Bits r1556Scale (by decide) r1556S0N2708
#print axioms r1556
end HopfSpec.MixedReport.FrozenRows.RowBatch
