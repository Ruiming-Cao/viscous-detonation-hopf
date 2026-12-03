import Round2uBatch0645P0
import Round2uBatch0645P1
import Round2uBatch0645P2
import Round2uBatch0645P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0645S0N1536 : Budget r0645Packed 645 r0645Den 0 1536 1615 := @join r0645Packed 645 r0645Den 0 768 768 265 1350 r0645Part0 r0645Part1
private theorem r0645S1536N1172 : Budget r0645Packed 645 r0645Den 1536 1172 1379 := @join r0645Packed 645 r0645Den 1536 768 404 1354 25 r0645Part2 r0645Part3
private theorem r0645S0N2708 : Budget r0645Packed 645 r0645Den 0 2708 2994 := @join r0645Packed 645 r0645Den 0 1536 1172 1615 1379 r0645S0N1536 r0645S1536N1172
theorem r0645 : (∑ j : Row, |coeff 645 j|) ≤ 8/10^11 :=
  close_row 645 (p:=r0645Packed) (d:=r0645Den) (b:=2994) r0645Bits r0645Scale (by decide) r0645S0N2708
#print axioms r0645
end HopfSpec.MixedReport.FrozenRows.RowBatch
