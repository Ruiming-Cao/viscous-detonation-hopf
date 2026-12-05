import Round2uBatch1998P0
import Round2uBatch1998P1
import Round2uBatch1998P2
import Round2uBatch1998P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1998S0N1536 : Budget r1998Packed 1998 r1998Den 0 1536 96 := @join r1998Packed 1998 r1998Den 0 768 768 48 48 r1998Part0 r1998Part1
private theorem r1998S1536N1172 : Budget r1998Packed 1998 r1998Den 1536 1172 846 := @join r1998Packed 1998 r1998Den 1536 768 404 821 25 r1998Part2 r1998Part3
private theorem r1998S0N2708 : Budget r1998Packed 1998 r1998Den 0 2708 942 := @join r1998Packed 1998 r1998Den 0 1536 1172 96 846 r1998S0N1536 r1998S1536N1172
theorem r1998 : (∑ j : Row, |coeff 1998 j|) ≤ 8/10^11 :=
  close_row 1998 (p:=r1998Packed) (d:=r1998Den) (b:=942) r1998Bits r1998Scale (by decide) r1998S0N2708
#print axioms r1998
end HopfSpec.MixedReport.FrozenRows.RowBatch
