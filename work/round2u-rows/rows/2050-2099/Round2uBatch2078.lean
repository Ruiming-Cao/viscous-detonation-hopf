import Round2uBatch2078P0
import Round2uBatch2078P1
import Round2uBatch2078P2
import Round2uBatch2078P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2078S0N1536 : Budget r2078Packed 2078 r2078Den 0 1536 96 := @join r2078Packed 2078 r2078Den 0 768 768 48 48 r2078Part0 r2078Part1
private theorem r2078S1536N1172 : Budget r2078Packed 2078 r2078Den 1536 1172 582 := @join r2078Packed 2078 r2078Den 1536 768 404 557 25 r2078Part2 r2078Part3
private theorem r2078S0N2708 : Budget r2078Packed 2078 r2078Den 0 2708 678 := @join r2078Packed 2078 r2078Den 0 1536 1172 96 582 r2078S0N1536 r2078S1536N1172
theorem r2078 : (∑ j : Row, |coeff 2078 j|) ≤ 8/10^11 :=
  close_row 2078 (p:=r2078Packed) (d:=r2078Den) (b:=678) r2078Bits r2078Scale (by decide) r2078S0N2708
#print axioms r2078
end HopfSpec.MixedReport.FrozenRows.RowBatch
