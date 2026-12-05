import Round2uBatch1752P0
import Round2uBatch1752P1
import Round2uBatch1752P2
import Round2uBatch1752P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1752S0N1536 : Budget r1752Packed 1752 r1752Den 0 1536 96 := @join r1752Packed 1752 r1752Den 0 768 768 48 48 r1752Part0 r1752Part1
private theorem r1752S1536N1172 : Budget r1752Packed 1752 r1752Den 1536 1172 449 := @join r1752Packed 1752 r1752Den 1536 768 404 424 25 r1752Part2 r1752Part3
private theorem r1752S0N2708 : Budget r1752Packed 1752 r1752Den 0 2708 545 := @join r1752Packed 1752 r1752Den 0 1536 1172 96 449 r1752S0N1536 r1752S1536N1172
theorem r1752 : (∑ j : Row, |coeff 1752 j|) ≤ 8/10^11 :=
  close_row 1752 (p:=r1752Packed) (d:=r1752Den) (b:=545) r1752Bits r1752Scale (by decide) r1752S0N2708
#print axioms r1752
end HopfSpec.MixedReport.FrozenRows.RowBatch
