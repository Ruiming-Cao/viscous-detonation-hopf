import Round2uBatch1486P0
import Round2uBatch1486P1
import Round2uBatch1486P2
import Round2uBatch1486P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1486S0N1536 : Budget r1486Packed 1486 r1486Den 0 1536 282 := @join r1486Packed 1486 r1486Den 0 768 768 48 234 r1486Part0 r1486Part1
private theorem r1486S1536N1172 : Budget r1486Packed 1486 r1486Den 1536 1172 2350 := @join r1486Packed 1486 r1486Den 1536 768 404 2323 27 r1486Part2 r1486Part3
private theorem r1486S0N2708 : Budget r1486Packed 1486 r1486Den 0 2708 2632 := @join r1486Packed 1486 r1486Den 0 1536 1172 282 2350 r1486S0N1536 r1486S1536N1172
theorem r1486 : (∑ j : Row, |coeff 1486 j|) ≤ 8/10^11 :=
  close_row 1486 (p:=r1486Packed) (d:=r1486Den) (b:=2632) r1486Bits r1486Scale (by decide) r1486S0N2708
#print axioms r1486
end HopfSpec.MixedReport.FrozenRows.RowBatch
