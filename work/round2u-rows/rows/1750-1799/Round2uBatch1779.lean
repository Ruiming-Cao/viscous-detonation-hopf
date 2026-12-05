import Round2uBatch1779P0
import Round2uBatch1779P1
import Round2uBatch1779P2
import Round2uBatch1779P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1779S0N1536 : Budget r1779Packed 1779 r1779Den 0 1536 96 := @join r1779Packed 1779 r1779Den 0 768 768 48 48 r1779Part0 r1779Part1
private theorem r1779S1536N1172 : Budget r1779Packed 1779 r1779Den 1536 1172 594 := @join r1779Packed 1779 r1779Den 1536 768 404 569 25 r1779Part2 r1779Part3
private theorem r1779S0N2708 : Budget r1779Packed 1779 r1779Den 0 2708 690 := @join r1779Packed 1779 r1779Den 0 1536 1172 96 594 r1779S0N1536 r1779S1536N1172
theorem r1779 : (∑ j : Row, |coeff 1779 j|) ≤ 8/10^11 :=
  close_row 1779 (p:=r1779Packed) (d:=r1779Den) (b:=690) r1779Bits r1779Scale (by decide) r1779S0N2708
#print axioms r1779
end HopfSpec.MixedReport.FrozenRows.RowBatch
