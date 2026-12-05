import Round2uBatch0789P0
import Round2uBatch0789P1
import Round2uBatch0789P2
import Round2uBatch0789P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0789S0N1536 : Budget r0789Packed 789 r0789Den 0 1536 1422 := @join r0789Packed 789 r0789Den 0 768 768 48 1374 r0789Part0 r0789Part1
private theorem r0789S1536N1172 : Budget r0789Packed 789 r0789Den 1536 1172 1450 := @join r0789Packed 789 r0789Den 1536 768 404 1425 25 r0789Part2 r0789Part3
private theorem r0789S0N2708 : Budget r0789Packed 789 r0789Den 0 2708 2872 := @join r0789Packed 789 r0789Den 0 1536 1172 1422 1450 r0789S0N1536 r0789S1536N1172
theorem r0789 : (∑ j : Row, |coeff 789 j|) ≤ 8/10^11 :=
  close_row 789 (p:=r0789Packed) (d:=r0789Den) (b:=2872) r0789Bits r0789Scale (by decide) r0789S0N2708
#print axioms r0789
end HopfSpec.MixedReport.FrozenRows.RowBatch
