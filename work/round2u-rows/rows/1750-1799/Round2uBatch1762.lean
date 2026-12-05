import Round2uBatch1762P0
import Round2uBatch1762P1
import Round2uBatch1762P2
import Round2uBatch1762P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1762S0N1536 : Budget r1762Packed 1762 r1762Den 0 1536 96 := @join r1762Packed 1762 r1762Den 0 768 768 48 48 r1762Part0 r1762Part1
private theorem r1762S1536N1172 : Budget r1762Packed 1762 r1762Den 1536 1172 1553 := @join r1762Packed 1762 r1762Den 1536 768 404 1527 26 r1762Part2 r1762Part3
private theorem r1762S0N2708 : Budget r1762Packed 1762 r1762Den 0 2708 1649 := @join r1762Packed 1762 r1762Den 0 1536 1172 96 1553 r1762S0N1536 r1762S1536N1172
theorem r1762 : (∑ j : Row, |coeff 1762 j|) ≤ 8/10^11 :=
  close_row 1762 (p:=r1762Packed) (d:=r1762Den) (b:=1649) r1762Bits r1762Scale (by decide) r1762S0N2708
#print axioms r1762
end HopfSpec.MixedReport.FrozenRows.RowBatch
