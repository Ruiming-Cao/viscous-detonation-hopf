import Round2uBatch0986P0
import Round2uBatch0986P1
import Round2uBatch0986P2
import Round2uBatch0986P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0986S0N1536 : Budget r0986Packed 986 r0986Den 0 1536 1694 := @join r0986Packed 986 r0986Den 0 768 768 48 1646 r0986Part0 r0986Part1
private theorem r0986S1536N1172 : Budget r0986Packed 986 r0986Den 1536 1172 2322 := @join r0986Packed 986 r0986Den 1536 768 404 2296 26 r0986Part2 r0986Part3
private theorem r0986S0N2708 : Budget r0986Packed 986 r0986Den 0 2708 4016 := @join r0986Packed 986 r0986Den 0 1536 1172 1694 2322 r0986S0N1536 r0986S1536N1172
theorem r0986 : (∑ j : Row, |coeff 986 j|) ≤ 8/10^11 :=
  close_row 986 (p:=r0986Packed) (d:=r0986Den) (b:=4016) r0986Bits r0986Scale (by decide) r0986S0N2708
#print axioms r0986
end HopfSpec.MixedReport.FrozenRows.RowBatch
