import Round2uBatch2461P0
import Round2uBatch2461P1
import Round2uBatch2461P2
import Round2uBatch2461P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2461S0N1536 : Budget r2461Packed 2461 r2461Den 0 1536 96 := @join r2461Packed 2461 r2461Den 0 768 768 48 48 r2461Part0 r2461Part1
private theorem r2461S1536N1172 : Budget r2461Packed 2461 r2461Den 1536 1172 2737 := @join r2461Packed 2461 r2461Den 1536 768 404 48 2689 r2461Part2 r2461Part3
private theorem r2461S0N2708 : Budget r2461Packed 2461 r2461Den 0 2708 2833 := @join r2461Packed 2461 r2461Den 0 1536 1172 96 2737 r2461S0N1536 r2461S1536N1172
theorem r2461 : (∑ j : Row, |coeff 2461 j|) ≤ 8/10^11 :=
  close_row 2461 (p:=r2461Packed) (d:=r2461Den) (b:=2833) r2461Bits r2461Scale (by decide) r2461S0N2708
#print axioms r2461
end HopfSpec.MixedReport.FrozenRows.RowBatch
