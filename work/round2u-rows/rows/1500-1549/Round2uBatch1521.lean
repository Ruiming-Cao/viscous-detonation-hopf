import Round2uBatch1521P0
import Round2uBatch1521P1
import Round2uBatch1521P2
import Round2uBatch1521P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1521S0N1536 : Budget r1521Packed 1521 r1521Den 0 1536 133 := @join r1521Packed 1521 r1521Den 0 768 768 48 85 r1521Part0 r1521Part1
private theorem r1521S1536N1172 : Budget r1521Packed 1521 r1521Den 1536 1172 1419 := @join r1521Packed 1521 r1521Den 1536 768 404 1394 25 r1521Part2 r1521Part3
private theorem r1521S0N2708 : Budget r1521Packed 1521 r1521Den 0 2708 1552 := @join r1521Packed 1521 r1521Den 0 1536 1172 133 1419 r1521S0N1536 r1521S1536N1172
theorem r1521 : (∑ j : Row, |coeff 1521 j|) ≤ 8/10^11 :=
  close_row 1521 (p:=r1521Packed) (d:=r1521Den) (b:=1552) r1521Bits r1521Scale (by decide) r1521S0N2708
#print axioms r1521
end HopfSpec.MixedReport.FrozenRows.RowBatch
