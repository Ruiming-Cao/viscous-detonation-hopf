import Round2uBatch1986P0
import Round2uBatch1986P1
import Round2uBatch1986P2
import Round2uBatch1986P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1986S0N1536 : Budget r1986Packed 1986 r1986Den 0 1536 96 := @join r1986Packed 1986 r1986Den 0 768 768 48 48 r1986Part0 r1986Part1
private theorem r1986S1536N1172 : Budget r1986Packed 1986 r1986Den 1536 1172 922 := @join r1986Packed 1986 r1986Den 1536 768 404 895 27 r1986Part2 r1986Part3
private theorem r1986S0N2708 : Budget r1986Packed 1986 r1986Den 0 2708 1018 := @join r1986Packed 1986 r1986Den 0 1536 1172 96 922 r1986S0N1536 r1986S1536N1172
theorem r1986 : (∑ j : Row, |coeff 1986 j|) ≤ 8/10^11 :=
  close_row 1986 (p:=r1986Packed) (d:=r1986Den) (b:=1018) r1986Bits r1986Scale (by decide) r1986S0N2708
#print axioms r1986
end HopfSpec.MixedReport.FrozenRows.RowBatch
