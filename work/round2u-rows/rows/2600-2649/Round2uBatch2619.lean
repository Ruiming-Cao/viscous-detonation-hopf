import Round2uBatch2619P0
import Round2uBatch2619P1
import Round2uBatch2619P2
import Round2uBatch2619P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2619S0N1536 : Budget r2619Packed 2619 r2619Den 0 1536 96 := @join r2619Packed 2619 r2619Den 0 768 768 48 48 r2619Part0 r2619Part1
private theorem r2619S1536N1172 : Budget r2619Packed 2619 r2619Den 1536 1172 929 := @join r2619Packed 2619 r2619Den 1536 768 404 48 881 r2619Part2 r2619Part3
private theorem r2619S0N2708 : Budget r2619Packed 2619 r2619Den 0 2708 1025 := @join r2619Packed 2619 r2619Den 0 1536 1172 96 929 r2619S0N1536 r2619S1536N1172
theorem r2619 : (∑ j : Row, |coeff 2619 j|) ≤ 8/10^11 :=
  close_row 2619 (p:=r2619Packed) (d:=r2619Den) (b:=1025) r2619Bits r2619Scale (by decide) r2619S0N2708
#print axioms r2619
end HopfSpec.MixedReport.FrozenRows.RowBatch
