import Round2uBatch1242P0
import Round2uBatch1242P1
import Round2uBatch1242P2
import Round2uBatch1242P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1242S0N1536 : Budget r1242Packed 1242 r1242Den 0 1536 1016 := @join r1242Packed 1242 r1242Den 0 768 768 48 968 r1242Part0 r1242Part1
private theorem r1242S1536N1172 : Budget r1242Packed 1242 r1242Den 1536 1172 2353 := @join r1242Packed 1242 r1242Den 1536 768 404 2328 25 r1242Part2 r1242Part3
private theorem r1242S0N2708 : Budget r1242Packed 1242 r1242Den 0 2708 3369 := @join r1242Packed 1242 r1242Den 0 1536 1172 1016 2353 r1242S0N1536 r1242S1536N1172
theorem r1242 : (∑ j : Row, |coeff 1242 j|) ≤ 8/10^11 :=
  close_row 1242 (p:=r1242Packed) (d:=r1242Den) (b:=3369) r1242Bits r1242Scale (by decide) r1242S0N2708
#print axioms r1242
end HopfSpec.MixedReport.FrozenRows.RowBatch
