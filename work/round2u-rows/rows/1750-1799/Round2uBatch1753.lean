import Round2uBatch1753P0
import Round2uBatch1753P1
import Round2uBatch1753P2
import Round2uBatch1753P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1753S0N1536 : Budget r1753Packed 1753 r1753Den 0 1536 96 := @join r1753Packed 1753 r1753Den 0 768 768 48 48 r1753Part0 r1753Part1
private theorem r1753S1536N1172 : Budget r1753Packed 1753 r1753Den 1536 1172 1011 := @join r1753Packed 1753 r1753Den 1536 768 404 986 25 r1753Part2 r1753Part3
private theorem r1753S0N2708 : Budget r1753Packed 1753 r1753Den 0 2708 1107 := @join r1753Packed 1753 r1753Den 0 1536 1172 96 1011 r1753S0N1536 r1753S1536N1172
theorem r1753 : (∑ j : Row, |coeff 1753 j|) ≤ 8/10^11 :=
  close_row 1753 (p:=r1753Packed) (d:=r1753Den) (b:=1107) r1753Bits r1753Scale (by decide) r1753S0N2708
#print axioms r1753
end HopfSpec.MixedReport.FrozenRows.RowBatch
