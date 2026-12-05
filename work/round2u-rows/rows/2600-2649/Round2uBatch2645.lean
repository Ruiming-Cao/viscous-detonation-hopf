import Round2uBatch2645P0
import Round2uBatch2645P1
import Round2uBatch2645P2
import Round2uBatch2645P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2645S0N1536 : Budget r2645Packed 2645 r2645Den 0 1536 96 := @join r2645Packed 2645 r2645Den 0 768 768 48 48 r2645Part0 r2645Part1
private theorem r2645S1536N1172 : Budget r2645Packed 2645 r2645Den 1536 1172 1164 := @join r2645Packed 2645 r2645Den 1536 768 404 48 1116 r2645Part2 r2645Part3
private theorem r2645S0N2708 : Budget r2645Packed 2645 r2645Den 0 2708 1260 := @join r2645Packed 2645 r2645Den 0 1536 1172 96 1164 r2645S0N1536 r2645S1536N1172
theorem r2645 : (∑ j : Row, |coeff 2645 j|) ≤ 8/10^11 :=
  close_row 2645 (p:=r2645Packed) (d:=r2645Den) (b:=1260) r2645Bits r2645Scale (by decide) r2645S0N2708
#print axioms r2645
end HopfSpec.MixedReport.FrozenRows.RowBatch
