import Round2uBatch1729P0
import Round2uBatch1729P1
import Round2uBatch1729P2
import Round2uBatch1729P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1729S0N1536 : Budget r1729Packed 1729 r1729Den 0 1536 96 := @join r1729Packed 1729 r1729Den 0 768 768 48 48 r1729Part0 r1729Part1
private theorem r1729S1536N1172 : Budget r1729Packed 1729 r1729Den 1536 1172 1011 := @join r1729Packed 1729 r1729Den 1536 768 404 986 25 r1729Part2 r1729Part3
private theorem r1729S0N2708 : Budget r1729Packed 1729 r1729Den 0 2708 1107 := @join r1729Packed 1729 r1729Den 0 1536 1172 96 1011 r1729S0N1536 r1729S1536N1172
theorem r1729 : (∑ j : Row, |coeff 1729 j|) ≤ 8/10^11 :=
  close_row 1729 (p:=r1729Packed) (d:=r1729Den) (b:=1107) r1729Bits r1729Scale (by decide) r1729S0N2708
#print axioms r1729
end HopfSpec.MixedReport.FrozenRows.RowBatch
