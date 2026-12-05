import Round2uBatch1460P0
import Round2uBatch1460P1
import Round2uBatch1460P2
import Round2uBatch1460P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1460S0N1536 : Budget r1460Packed 1460 r1460Den 0 1536 168 := @join r1460Packed 1460 r1460Den 0 768 768 48 120 r1460Part0 r1460Part1
private theorem r1460S1536N1172 : Budget r1460Packed 1460 r1460Den 1536 1172 627 := @join r1460Packed 1460 r1460Den 1536 768 404 602 25 r1460Part2 r1460Part3
private theorem r1460S0N2708 : Budget r1460Packed 1460 r1460Den 0 2708 795 := @join r1460Packed 1460 r1460Den 0 1536 1172 168 627 r1460S0N1536 r1460S1536N1172
theorem r1460 : (∑ j : Row, |coeff 1460 j|) ≤ 8/10^11 :=
  close_row 1460 (p:=r1460Packed) (d:=r1460Den) (b:=795) r1460Bits r1460Scale (by decide) r1460S0N2708
#print axioms r1460
end HopfSpec.MixedReport.FrozenRows.RowBatch
