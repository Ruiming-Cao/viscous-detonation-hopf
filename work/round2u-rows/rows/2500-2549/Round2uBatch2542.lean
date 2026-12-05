import Round2uBatch2542P0
import Round2uBatch2542P1
import Round2uBatch2542P2
import Round2uBatch2542P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2542S0N1536 : Budget r2542Packed 2542 r2542Den 0 1536 96 := @join r2542Packed 2542 r2542Den 0 768 768 48 48 r2542Part0 r2542Part1
private theorem r2542S1536N1172 : Budget r2542Packed 2542 r2542Den 1536 1172 5382 := @join r2542Packed 2542 r2542Den 1536 768 404 48 5334 r2542Part2 r2542Part3
private theorem r2542S0N2708 : Budget r2542Packed 2542 r2542Den 0 2708 5478 := @join r2542Packed 2542 r2542Den 0 1536 1172 96 5382 r2542S0N1536 r2542S1536N1172
theorem r2542 : (∑ j : Row, |coeff 2542 j|) ≤ 8/10^11 :=
  close_row 2542 (p:=r2542Packed) (d:=r2542Den) (b:=5478) r2542Bits r2542Scale (by decide) r2542S0N2708
#print axioms r2542
end HopfSpec.MixedReport.FrozenRows.RowBatch
