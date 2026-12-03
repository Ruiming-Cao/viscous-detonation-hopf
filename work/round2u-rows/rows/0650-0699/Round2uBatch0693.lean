import Round2uBatch0693P0
import Round2uBatch0693P1
import Round2uBatch0693P2
import Round2uBatch0693P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0693S0N1536 : Budget r0693Packed 693 r0693Den 0 1536 1513 := @join r0693Packed 693 r0693Den 0 768 768 193 1320 r0693Part0 r0693Part1
private theorem r0693S1536N1172 : Budget r0693Packed 693 r0693Den 1536 1172 1370 := @join r0693Packed 693 r0693Den 1536 768 404 1345 25 r0693Part2 r0693Part3
private theorem r0693S0N2708 : Budget r0693Packed 693 r0693Den 0 2708 2883 := @join r0693Packed 693 r0693Den 0 1536 1172 1513 1370 r0693S0N1536 r0693S1536N1172
theorem r0693 : (∑ j : Row, |coeff 693 j|) ≤ 8/10^11 :=
  close_row 693 (p:=r0693Packed) (d:=r0693Den) (b:=2883) r0693Bits r0693Scale (by decide) r0693S0N2708
#print axioms r0693
end HopfSpec.MixedReport.FrozenRows.RowBatch
