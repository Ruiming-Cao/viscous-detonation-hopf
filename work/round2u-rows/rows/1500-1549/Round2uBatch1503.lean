import Round2uBatch1503P0
import Round2uBatch1503P1
import Round2uBatch1503P2
import Round2uBatch1503P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1503S0N1536 : Budget r1503Packed 1503 r1503Den 0 1536 177 := @join r1503Packed 1503 r1503Den 0 768 768 48 129 r1503Part0 r1503Part1
private theorem r1503S1536N1172 : Budget r1503Packed 1503 r1503Den 1536 1172 811 := @join r1503Packed 1503 r1503Den 1536 768 404 786 25 r1503Part2 r1503Part3
private theorem r1503S0N2708 : Budget r1503Packed 1503 r1503Den 0 2708 988 := @join r1503Packed 1503 r1503Den 0 1536 1172 177 811 r1503S0N1536 r1503S1536N1172
theorem r1503 : (∑ j : Row, |coeff 1503 j|) ≤ 8/10^11 :=
  close_row 1503 (p:=r1503Packed) (d:=r1503Den) (b:=988) r1503Bits r1503Scale (by decide) r1503S0N2708
#print axioms r1503
end HopfSpec.MixedReport.FrozenRows.RowBatch
