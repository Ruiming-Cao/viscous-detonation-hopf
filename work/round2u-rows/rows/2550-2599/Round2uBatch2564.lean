import Round2uBatch2564P0
import Round2uBatch2564P1
import Round2uBatch2564P2
import Round2uBatch2564P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2564S0N1536 : Budget r2564Packed 2564 r2564Den 0 1536 96 := @join r2564Packed 2564 r2564Den 0 768 768 48 48 r2564Part0 r2564Part1
private theorem r2564S1536N1172 : Budget r2564Packed 2564 r2564Den 1536 1172 800 := @join r2564Packed 2564 r2564Den 1536 768 404 48 752 r2564Part2 r2564Part3
private theorem r2564S0N2708 : Budget r2564Packed 2564 r2564Den 0 2708 896 := @join r2564Packed 2564 r2564Den 0 1536 1172 96 800 r2564S0N1536 r2564S1536N1172
theorem r2564 : (∑ j : Row, |coeff 2564 j|) ≤ 8/10^11 :=
  close_row 2564 (p:=r2564Packed) (d:=r2564Den) (b:=896) r2564Bits r2564Scale (by decide) r2564S0N2708
#print axioms r2564
end HopfSpec.MixedReport.FrozenRows.RowBatch
