import Round2uBatch2432P0
import Round2uBatch2432P1
import Round2uBatch2432P2
import Round2uBatch2432P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2432S0N1536 : Budget r2432Packed 2432 r2432Den 0 1536 96 := @join r2432Packed 2432 r2432Den 0 768 768 48 48 r2432Part0 r2432Part1
private theorem r2432S1536N1172 : Budget r2432Packed 2432 r2432Den 1536 1172 781 := @join r2432Packed 2432 r2432Den 1536 768 404 48 733 r2432Part2 r2432Part3
private theorem r2432S0N2708 : Budget r2432Packed 2432 r2432Den 0 2708 877 := @join r2432Packed 2432 r2432Den 0 1536 1172 96 781 r2432S0N1536 r2432S1536N1172
theorem r2432 : (∑ j : Row, |coeff 2432 j|) ≤ 8/10^11 :=
  close_row 2432 (p:=r2432Packed) (d:=r2432Den) (b:=877) r2432Bits r2432Scale (by decide) r2432S0N2708
#print axioms r2432
end HopfSpec.MixedReport.FrozenRows.RowBatch
