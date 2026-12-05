import Round2uBatch1885P0
import Round2uBatch1885P1
import Round2uBatch1885P2
import Round2uBatch1885P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1885S0N1536 : Budget r1885Packed 1885 r1885Den 0 1536 96 := @join r1885Packed 1885 r1885Den 0 768 768 48 48 r1885Part0 r1885Part1
private theorem r1885S1536N1172 : Budget r1885Packed 1885 r1885Den 1536 1172 714 := @join r1885Packed 1885 r1885Den 1536 768 404 689 25 r1885Part2 r1885Part3
private theorem r1885S0N2708 : Budget r1885Packed 1885 r1885Den 0 2708 810 := @join r1885Packed 1885 r1885Den 0 1536 1172 96 714 r1885S0N1536 r1885S1536N1172
theorem r1885 : (∑ j : Row, |coeff 1885 j|) ≤ 8/10^11 :=
  close_row 1885 (p:=r1885Packed) (d:=r1885Den) (b:=810) r1885Bits r1885Scale (by decide) r1885S0N2708
#print axioms r1885
end HopfSpec.MixedReport.FrozenRows.RowBatch
