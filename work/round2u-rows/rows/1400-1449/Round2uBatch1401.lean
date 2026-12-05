import Round2uBatch1401P0
import Round2uBatch1401P1
import Round2uBatch1401P2
import Round2uBatch1401P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1401S0N1536 : Budget r1401Packed 1401 r1401Den 0 1536 394 := @join r1401Packed 1401 r1401Den 0 768 768 48 346 r1401Part0 r1401Part1
private theorem r1401S1536N1172 : Budget r1401Packed 1401 r1401Den 1536 1172 1456 := @join r1401Packed 1401 r1401Den 1536 768 404 1431 25 r1401Part2 r1401Part3
private theorem r1401S0N2708 : Budget r1401Packed 1401 r1401Den 0 2708 1850 := @join r1401Packed 1401 r1401Den 0 1536 1172 394 1456 r1401S0N1536 r1401S1536N1172
theorem r1401 : (∑ j : Row, |coeff 1401 j|) ≤ 8/10^11 :=
  close_row 1401 (p:=r1401Packed) (d:=r1401Den) (b:=1850) r1401Bits r1401Scale (by decide) r1401S0N2708
#print axioms r1401
end HopfSpec.MixedReport.FrozenRows.RowBatch
