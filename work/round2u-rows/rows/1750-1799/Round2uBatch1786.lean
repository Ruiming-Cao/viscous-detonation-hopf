import Round2uBatch1786P0
import Round2uBatch1786P1
import Round2uBatch1786P2
import Round2uBatch1786P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1786S0N1536 : Budget r1786Packed 1786 r1786Den 0 1536 96 := @join r1786Packed 1786 r1786Den 0 768 768 48 48 r1786Part0 r1786Part1
private theorem r1786S1536N1172 : Budget r1786Packed 1786 r1786Den 1536 1172 1578 := @join r1786Packed 1786 r1786Den 1536 768 404 1552 26 r1786Part2 r1786Part3
private theorem r1786S0N2708 : Budget r1786Packed 1786 r1786Den 0 2708 1674 := @join r1786Packed 1786 r1786Den 0 1536 1172 96 1578 r1786S0N1536 r1786S1536N1172
theorem r1786 : (∑ j : Row, |coeff 1786 j|) ≤ 8/10^11 :=
  close_row 1786 (p:=r1786Packed) (d:=r1786Den) (b:=1674) r1786Bits r1786Scale (by decide) r1786S0N2708
#print axioms r1786
end HopfSpec.MixedReport.FrozenRows.RowBatch
