import Round2uBatch1782P0
import Round2uBatch1782P1
import Round2uBatch1782P2
import Round2uBatch1782P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1782S0N1536 : Budget r1782Packed 1782 r1782Den 0 1536 96 := @join r1782Packed 1782 r1782Den 0 768 768 48 48 r1782Part0 r1782Part1
private theorem r1782S1536N1172 : Budget r1782Packed 1782 r1782Den 1536 1172 1580 := @join r1782Packed 1782 r1782Den 1536 768 404 1555 25 r1782Part2 r1782Part3
private theorem r1782S0N2708 : Budget r1782Packed 1782 r1782Den 0 2708 1676 := @join r1782Packed 1782 r1782Den 0 1536 1172 96 1580 r1782S0N1536 r1782S1536N1172
theorem r1782 : (∑ j : Row, |coeff 1782 j|) ≤ 8/10^11 :=
  close_row 1782 (p:=r1782Packed) (d:=r1782Den) (b:=1676) r1782Bits r1782Scale (by decide) r1782S0N2708
#print axioms r1782
end HopfSpec.MixedReport.FrozenRows.RowBatch
