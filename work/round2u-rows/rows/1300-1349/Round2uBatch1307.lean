import Round2uBatch1307P0
import Round2uBatch1307P1
import Round2uBatch1307P2
import Round2uBatch1307P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1307S0N1536 : Budget r1307Packed 1307 r1307Den 0 1536 367 := @join r1307Packed 1307 r1307Den 0 768 768 48 319 r1307Part0 r1307Part1
private theorem r1307S1536N1172 : Budget r1307Packed 1307 r1307Den 1536 1172 828 := @join r1307Packed 1307 r1307Den 1536 768 404 803 25 r1307Part2 r1307Part3
private theorem r1307S0N2708 : Budget r1307Packed 1307 r1307Den 0 2708 1195 := @join r1307Packed 1307 r1307Den 0 1536 1172 367 828 r1307S0N1536 r1307S1536N1172
theorem r1307 : (∑ j : Row, |coeff 1307 j|) ≤ 8/10^11 :=
  close_row 1307 (p:=r1307Packed) (d:=r1307Den) (b:=1195) r1307Bits r1307Scale (by decide) r1307S0N2708
#print axioms r1307
end HopfSpec.MixedReport.FrozenRows.RowBatch
