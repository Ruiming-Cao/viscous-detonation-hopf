import Round2uBatch1806P0
import Round2uBatch1806P1
import Round2uBatch1806P2
import Round2uBatch1806P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1806S0N1536 : Budget r1806Packed 1806 r1806Den 0 1536 96 := @join r1806Packed 1806 r1806Den 0 768 768 48 48 r1806Part0 r1806Part1
private theorem r1806S1536N1172 : Budget r1806Packed 1806 r1806Den 1536 1172 1574 := @join r1806Packed 1806 r1806Den 1536 768 404 1549 25 r1806Part2 r1806Part3
private theorem r1806S0N2708 : Budget r1806Packed 1806 r1806Den 0 2708 1670 := @join r1806Packed 1806 r1806Den 0 1536 1172 96 1574 r1806S0N1536 r1806S1536N1172
theorem r1806 : (∑ j : Row, |coeff 1806 j|) ≤ 8/10^11 :=
  close_row 1806 (p:=r1806Packed) (d:=r1806Den) (b:=1670) r1806Bits r1806Scale (by decide) r1806S0N2708
#print axioms r1806
end HopfSpec.MixedReport.FrozenRows.RowBatch
