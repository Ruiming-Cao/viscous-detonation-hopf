import Round2uBatch0316P0
import Round2uBatch0316P1
import Round2uBatch0316P2
import Round2uBatch0316P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0316S0N1536 : Budget r0316Packed 316 r0316Den 0 1536 955 := @join r0316Packed 316 r0316Den 0 768 768 345 610 r0316Part0 r0316Part1
private theorem r0316S1536N1172 : Budget r0316Packed 316 r0316Den 1536 1172 619 := @join r0316Packed 316 r0316Den 1536 768 404 594 25 r0316Part2 r0316Part3
private theorem r0316S0N2708 : Budget r0316Packed 316 r0316Den 0 2708 1574 := @join r0316Packed 316 r0316Den 0 1536 1172 955 619 r0316S0N1536 r0316S1536N1172
theorem r0316 : (∑ j : Row, |coeff 316 j|) ≤ 8/10^11 :=
  close_row 316 (p:=r0316Packed) (d:=r0316Den) (b:=1574) r0316Bits r0316Scale (by decide) r0316S0N2708
#print axioms r0316
end HopfSpec.MixedReport.FrozenRows.RowBatch
