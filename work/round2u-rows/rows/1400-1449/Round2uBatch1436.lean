import Round2uBatch1436P0
import Round2uBatch1436P1
import Round2uBatch1436P2
import Round2uBatch1436P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1436S0N1536 : Budget r1436Packed 1436 r1436Den 0 1536 172 := @join r1436Packed 1436 r1436Den 0 768 768 48 124 r1436Part0 r1436Part1
private theorem r1436S1536N1172 : Budget r1436Packed 1436 r1436Den 1536 1172 619 := @join r1436Packed 1436 r1436Den 1536 768 404 594 25 r1436Part2 r1436Part3
private theorem r1436S0N2708 : Budget r1436Packed 1436 r1436Den 0 2708 791 := @join r1436Packed 1436 r1436Den 0 1536 1172 172 619 r1436S0N1536 r1436S1536N1172
theorem r1436 : (∑ j : Row, |coeff 1436 j|) ≤ 8/10^11 :=
  close_row 1436 (p:=r1436Packed) (d:=r1436Den) (b:=791) r1436Bits r1436Scale (by decide) r1436S0N2708
#print axioms r1436
end HopfSpec.MixedReport.FrozenRows.RowBatch
