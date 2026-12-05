import Round2uBatch1993P0
import Round2uBatch1993P1
import Round2uBatch1993P2
import Round2uBatch1993P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1993S0N1536 : Budget r1993Packed 1993 r1993Den 0 1536 96 := @join r1993Packed 1993 r1993Den 0 768 768 48 48 r1993Part0 r1993Part1
private theorem r1993S1536N1172 : Budget r1993Packed 1993 r1993Den 1536 1172 454 := @join r1993Packed 1993 r1993Den 1536 768 404 429 25 r1993Part2 r1993Part3
private theorem r1993S0N2708 : Budget r1993Packed 1993 r1993Den 0 2708 550 := @join r1993Packed 1993 r1993Den 0 1536 1172 96 454 r1993S0N1536 r1993S1536N1172
theorem r1993 : (∑ j : Row, |coeff 1993 j|) ≤ 8/10^11 :=
  close_row 1993 (p:=r1993Packed) (d:=r1993Den) (b:=550) r1993Bits r1993Scale (by decide) r1993S0N2708
#print axioms r1993
end HopfSpec.MixedReport.FrozenRows.RowBatch
