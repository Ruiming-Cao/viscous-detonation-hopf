import Round2uBatch1737P0
import Round2uBatch1737P1
import Round2uBatch1737P2
import Round2uBatch1737P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1737S0N1536 : Budget r1737Packed 1737 r1737Den 0 1536 96 := @join r1737Packed 1737 r1737Den 0 768 768 48 48 r1737Part0 r1737Part1
private theorem r1737S1536N1172 : Budget r1737Packed 1737 r1737Den 1536 1172 906 := @join r1737Packed 1737 r1737Den 1536 768 404 881 25 r1737Part2 r1737Part3
private theorem r1737S0N2708 : Budget r1737Packed 1737 r1737Den 0 2708 1002 := @join r1737Packed 1737 r1737Den 0 1536 1172 96 906 r1737S0N1536 r1737S1536N1172
theorem r1737 : (∑ j : Row, |coeff 1737 j|) ≤ 8/10^11 :=
  close_row 1737 (p:=r1737Packed) (d:=r1737Den) (b:=1002) r1737Bits r1737Scale (by decide) r1737S0N2708
#print axioms r1737
end HopfSpec.MixedReport.FrozenRows.RowBatch
