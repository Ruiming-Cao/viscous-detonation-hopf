import Round2uBatch1686P0
import Round2uBatch1686P1
import Round2uBatch1686P2
import Round2uBatch1686P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1686S0N1536 : Budget r1686Packed 1686 r1686Den 0 1536 96 := @join r1686Packed 1686 r1686Den 0 768 768 48 48 r1686Part0 r1686Part1
private theorem r1686S1536N1172 : Budget r1686Packed 1686 r1686Den 1536 1172 1757 := @join r1686Packed 1686 r1686Den 1536 768 404 1732 25 r1686Part2 r1686Part3
private theorem r1686S0N2708 : Budget r1686Packed 1686 r1686Den 0 2708 1853 := @join r1686Packed 1686 r1686Den 0 1536 1172 96 1757 r1686S0N1536 r1686S1536N1172
theorem r1686 : (∑ j : Row, |coeff 1686 j|) ≤ 8/10^11 :=
  close_row 1686 (p:=r1686Packed) (d:=r1686Den) (b:=1853) r1686Bits r1686Scale (by decide) r1686S0N2708
#print axioms r1686
end HopfSpec.MixedReport.FrozenRows.RowBatch
