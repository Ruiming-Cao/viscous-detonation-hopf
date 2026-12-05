import Round2uBatch1927P0
import Round2uBatch1927P1
import Round2uBatch1927P2
import Round2uBatch1927P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1927S0N1536 : Budget r1927Packed 1927 r1927Den 0 1536 96 := @join r1927Packed 1927 r1927Den 0 768 768 48 48 r1927Part0 r1927Part1
private theorem r1927S1536N1172 : Budget r1927Packed 1927 r1927Den 1536 1172 378 := @join r1927Packed 1927 r1927Den 1536 768 404 353 25 r1927Part2 r1927Part3
private theorem r1927S0N2708 : Budget r1927Packed 1927 r1927Den 0 2708 474 := @join r1927Packed 1927 r1927Den 0 1536 1172 96 378 r1927S0N1536 r1927S1536N1172
theorem r1927 : (∑ j : Row, |coeff 1927 j|) ≤ 8/10^11 :=
  close_row 1927 (p:=r1927Packed) (d:=r1927Den) (b:=474) r1927Bits r1927Scale (by decide) r1927S0N2708
#print axioms r1927
end HopfSpec.MixedReport.FrozenRows.RowBatch
