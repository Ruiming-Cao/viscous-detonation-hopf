import Round2uBatch2498P0
import Round2uBatch2498P1
import Round2uBatch2498P2
import Round2uBatch2498P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2498S0N1536 : Budget r2498Packed 2498 r2498Den 0 1536 96 := @join r2498Packed 2498 r2498Den 0 768 768 48 48 r2498Part0 r2498Part1
private theorem r2498S1536N1172 : Budget r2498Packed 2498 r2498Den 1536 1172 6399 := @join r2498Packed 2498 r2498Den 1536 768 404 48 6351 r2498Part2 r2498Part3
private theorem r2498S0N2708 : Budget r2498Packed 2498 r2498Den 0 2708 6495 := @join r2498Packed 2498 r2498Den 0 1536 1172 96 6399 r2498S0N1536 r2498S1536N1172
theorem r2498 : (∑ j : Row, |coeff 2498 j|) ≤ 8/10^11 :=
  close_row 2498 (p:=r2498Packed) (d:=r2498Den) (b:=6495) r2498Bits r2498Scale (by decide) r2498S0N2708
#print axioms r2498
end HopfSpec.MixedReport.FrozenRows.RowBatch
