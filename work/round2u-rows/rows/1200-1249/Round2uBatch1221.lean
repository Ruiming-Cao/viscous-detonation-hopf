import Round2uBatch1221P0
import Round2uBatch1221P1
import Round2uBatch1221P2
import Round2uBatch1221P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1221S0N1536 : Budget r1221Packed 1221 r1221Den 0 1536 756 := @join r1221Packed 1221 r1221Den 0 768 768 48 708 r1221Part0 r1221Part1
private theorem r1221S1536N1172 : Budget r1221Packed 1221 r1221Den 1536 1172 1492 := @join r1221Packed 1221 r1221Den 1536 768 404 1467 25 r1221Part2 r1221Part3
private theorem r1221S0N2708 : Budget r1221Packed 1221 r1221Den 0 2708 2248 := @join r1221Packed 1221 r1221Den 0 1536 1172 756 1492 r1221S0N1536 r1221S1536N1172
theorem r1221 : (∑ j : Row, |coeff 1221 j|) ≤ 8/10^11 :=
  close_row 1221 (p:=r1221Packed) (d:=r1221Den) (b:=2248) r1221Bits r1221Scale (by decide) r1221S0N2708
#print axioms r1221
end HopfSpec.MixedReport.FrozenRows.RowBatch
