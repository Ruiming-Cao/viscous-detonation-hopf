import Round2uBatch1026P0
import Round2uBatch1026P1
import Round2uBatch1026P2
import Round2uBatch1026P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1026S0N1536 : Budget r1026Packed 1026 r1026Den 0 1536 1739 := @join r1026Packed 1026 r1026Den 0 768 768 48 1691 r1026Part0 r1026Part1
private theorem r1026S1536N1172 : Budget r1026Packed 1026 r1026Den 1536 1172 2421 := @join r1026Packed 1026 r1026Den 1536 768 404 2396 25 r1026Part2 r1026Part3
private theorem r1026S0N2708 : Budget r1026Packed 1026 r1026Den 0 2708 4160 := @join r1026Packed 1026 r1026Den 0 1536 1172 1739 2421 r1026S0N1536 r1026S1536N1172
theorem r1026 : (∑ j : Row, |coeff 1026 j|) ≤ 8/10^11 :=
  close_row 1026 (p:=r1026Packed) (d:=r1026Den) (b:=4160) r1026Bits r1026Scale (by decide) r1026S0N2708
#print axioms r1026
end HopfSpec.MixedReport.FrozenRows.RowBatch
