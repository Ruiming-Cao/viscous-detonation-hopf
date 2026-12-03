import Round2uBatch0589P0
import Round2uBatch0589P1
import Round2uBatch0589P2
import Round2uBatch0589P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0589S0N1536 : Budget r0589Packed 589 r0589Den 0 1536 1734 := @join r0589Packed 589 r0589Den 0 768 768 362 1372 r0589Part0 r0589Part1
private theorem r0589S1536N1172 : Budget r0589Packed 589 r0589Den 1536 1172 1354 := @join r0589Packed 589 r0589Den 1536 768 404 1329 25 r0589Part2 r0589Part3
private theorem r0589S0N2708 : Budget r0589Packed 589 r0589Den 0 2708 3088 := @join r0589Packed 589 r0589Den 0 1536 1172 1734 1354 r0589S0N1536 r0589S1536N1172
theorem r0589 : (∑ j : Row, |coeff 589 j|) ≤ 8/10^11 :=
  close_row 589 (p:=r0589Packed) (d:=r0589Den) (b:=3088) r0589Bits r0589Scale (by decide) r0589S0N2708
#print axioms r0589
end HopfSpec.MixedReport.FrozenRows.RowBatch
