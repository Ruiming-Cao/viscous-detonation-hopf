import Round2uBatch0436P0
import Round2uBatch0436P1
import Round2uBatch0436P2
import Round2uBatch0436P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0436S0N1536 : Budget r0436Packed 436 r0436Den 0 1536 809 := @join r0436Packed 436 r0436Den 0 768 768 270 539 r0436Part0 r0436Part1
private theorem r0436S1536N1172 : Budget r0436Packed 436 r0436Den 1536 1172 630 := @join r0436Packed 436 r0436Den 1536 768 404 605 25 r0436Part2 r0436Part3
private theorem r0436S0N2708 : Budget r0436Packed 436 r0436Den 0 2708 1439 := @join r0436Packed 436 r0436Den 0 1536 1172 809 630 r0436S0N1536 r0436S1536N1172
theorem r0436 : (∑ j : Row, |coeff 436 j|) ≤ 8/10^11 :=
  close_row 436 (p:=r0436Packed) (d:=r0436Den) (b:=1439) r0436Bits r0436Scale (by decide) r0436S0N2708
#print axioms r0436
end HopfSpec.MixedReport.FrozenRows.RowBatch
