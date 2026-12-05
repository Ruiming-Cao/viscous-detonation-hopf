import Round2uBatch1893P0
import Round2uBatch1893P1
import Round2uBatch1893P2
import Round2uBatch1893P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1893S0N1536 : Budget r1893Packed 1893 r1893Den 0 1536 96 := @join r1893Packed 1893 r1893Den 0 768 768 48 48 r1893Part0 r1893Part1
private theorem r1893S1536N1172 : Budget r1893Packed 1893 r1893Den 1536 1172 692 := @join r1893Packed 1893 r1893Den 1536 768 404 667 25 r1893Part2 r1893Part3
private theorem r1893S0N2708 : Budget r1893Packed 1893 r1893Den 0 2708 788 := @join r1893Packed 1893 r1893Den 0 1536 1172 96 692 r1893S0N1536 r1893S1536N1172
theorem r1893 : (∑ j : Row, |coeff 1893 j|) ≤ 8/10^11 :=
  close_row 1893 (p:=r1893Packed) (d:=r1893Den) (b:=788) r1893Bits r1893Scale (by decide) r1893S0N2708
#print axioms r1893
end HopfSpec.MixedReport.FrozenRows.RowBatch
