import Round2uBatch2574P0
import Round2uBatch2574P1
import Round2uBatch2574P2
import Round2uBatch2574P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2574S0N1536 : Budget r2574Packed 2574 r2574Den 0 1536 96 := @join r2574Packed 2574 r2574Den 0 768 768 48 48 r2574Part0 r2574Part1
private theorem r2574S1536N1172 : Budget r2574Packed 2574 r2574Den 1536 1172 4730 := @join r2574Packed 2574 r2574Den 1536 768 404 48 4682 r2574Part2 r2574Part3
private theorem r2574S0N2708 : Budget r2574Packed 2574 r2574Den 0 2708 4826 := @join r2574Packed 2574 r2574Den 0 1536 1172 96 4730 r2574S0N1536 r2574S1536N1172
theorem r2574 : (∑ j : Row, |coeff 2574 j|) ≤ 8/10^11 :=
  close_row 2574 (p:=r2574Packed) (d:=r2574Den) (b:=4826) r2574Bits r2574Scale (by decide) r2574S0N2708
#print axioms r2574
end HopfSpec.MixedReport.FrozenRows.RowBatch
