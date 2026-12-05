import Round2uBatch1853P0
import Round2uBatch1853P1
import Round2uBatch1853P2
import Round2uBatch1853P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1853S0N1536 : Budget r1853Packed 1853 r1853Den 0 1536 96 := @join r1853Packed 1853 r1853Den 0 768 768 48 48 r1853Part0 r1853Part1
private theorem r1853S1536N1172 : Budget r1853Packed 1853 r1853Den 1536 1172 776 := @join r1853Packed 1853 r1853Den 1536 768 404 751 25 r1853Part2 r1853Part3
private theorem r1853S0N2708 : Budget r1853Packed 1853 r1853Den 0 2708 872 := @join r1853Packed 1853 r1853Den 0 1536 1172 96 776 r1853S0N1536 r1853S1536N1172
theorem r1853 : (∑ j : Row, |coeff 1853 j|) ≤ 8/10^11 :=
  close_row 1853 (p:=r1853Packed) (d:=r1853Den) (b:=872) r1853Bits r1853Scale (by decide) r1853S0N2708
#print axioms r1853
end HopfSpec.MixedReport.FrozenRows.RowBatch
