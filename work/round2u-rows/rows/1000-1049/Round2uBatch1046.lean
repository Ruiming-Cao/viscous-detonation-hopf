import Round2uBatch1046P0
import Round2uBatch1046P1
import Round2uBatch1046P2
import Round2uBatch1046P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1046S0N1536 : Budget r1046Packed 1046 r1046Den 0 1536 1609 := @join r1046Packed 1046 r1046Den 0 768 768 48 1561 r1046Part0 r1046Part1
private theorem r1046S1536N1172 : Budget r1046Packed 1046 r1046Den 1536 1172 2159 := @join r1046Packed 1046 r1046Den 1536 768 404 2134 25 r1046Part2 r1046Part3
private theorem r1046S0N2708 : Budget r1046Packed 1046 r1046Den 0 2708 3768 := @join r1046Packed 1046 r1046Den 0 1536 1172 1609 2159 r1046S0N1536 r1046S1536N1172
theorem r1046 : (∑ j : Row, |coeff 1046 j|) ≤ 8/10^11 :=
  close_row 1046 (p:=r1046Packed) (d:=r1046Den) (b:=3768) r1046Bits r1046Scale (by decide) r1046S0N2708
#print axioms r1046
end HopfSpec.MixedReport.FrozenRows.RowBatch
