import Round2uBatch2599P0
import Round2uBatch2599P1
import Round2uBatch2599P2
import Round2uBatch2599P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2599S0N1536 : Budget r2599Packed 2599 r2599Den 0 1536 96 := @join r2599Packed 2599 r2599Den 0 768 768 48 48 r2599Part0 r2599Part1
private theorem r2599S1536N1172 : Budget r2599Packed 2599 r2599Den 1536 1172 660 := @join r2599Packed 2599 r2599Den 1536 768 404 48 612 r2599Part2 r2599Part3
private theorem r2599S0N2708 : Budget r2599Packed 2599 r2599Den 0 2708 756 := @join r2599Packed 2599 r2599Den 0 1536 1172 96 660 r2599S0N1536 r2599S1536N1172
theorem r2599 : (∑ j : Row, |coeff 2599 j|) ≤ 8/10^11 :=
  close_row 2599 (p:=r2599Packed) (d:=r2599Den) (b:=756) r2599Bits r2599Scale (by decide) r2599S0N2708
#print axioms r2599
end HopfSpec.MixedReport.FrozenRows.RowBatch
