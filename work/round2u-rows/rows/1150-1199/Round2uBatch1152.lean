import Round2uBatch1152P0
import Round2uBatch1152P1
import Round2uBatch1152P2
import Round2uBatch1152P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1152S0N1536 : Budget r1152Packed 1152 r1152Den 0 1536 372 := @join r1152Packed 1152 r1152Den 0 768 768 48 324 r1152Part0 r1152Part1
private theorem r1152S1536N1172 : Budget r1152Packed 1152 r1152Den 1536 1172 634 := @join r1152Packed 1152 r1152Den 1536 768 404 609 25 r1152Part2 r1152Part3
private theorem r1152S0N2708 : Budget r1152Packed 1152 r1152Den 0 2708 1006 := @join r1152Packed 1152 r1152Den 0 1536 1172 372 634 r1152S0N1536 r1152S1536N1172
theorem r1152 : (∑ j : Row, |coeff 1152 j|) ≤ 8/10^11 :=
  close_row 1152 (p:=r1152Packed) (d:=r1152Den) (b:=1006) r1152Bits r1152Scale (by decide) r1152S0N2708
#print axioms r1152
end HopfSpec.MixedReport.FrozenRows.RowBatch
