import Round2uBatch0468P0
import Round2uBatch0468P1
import Round2uBatch0468P2
import Round2uBatch0468P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0468S0N1536 : Budget r0468Packed 468 r0468Den 0 1536 833 := @join r0468Packed 468 r0468Den 0 768 768 246 587 r0468Part0 r0468Part1
private theorem r0468S1536N1172 : Budget r0468Packed 468 r0468Den 1536 1172 603 := @join r0468Packed 468 r0468Den 1536 768 404 578 25 r0468Part2 r0468Part3
private theorem r0468S0N2708 : Budget r0468Packed 468 r0468Den 0 2708 1436 := @join r0468Packed 468 r0468Den 0 1536 1172 833 603 r0468S0N1536 r0468S1536N1172
theorem r0468 : (∑ j : Row, |coeff 468 j|) ≤ 8/10^11 :=
  close_row 468 (p:=r0468Packed) (d:=r0468Den) (b:=1436) r0468Bits r0468Scale (by decide) r0468S0N2708
#print axioms r0468
end HopfSpec.MixedReport.FrozenRows.RowBatch
