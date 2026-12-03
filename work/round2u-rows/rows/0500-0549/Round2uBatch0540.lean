import Round2uBatch0540P0
import Round2uBatch0540P1
import Round2uBatch0540P2
import Round2uBatch0540P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0540S0N1536 : Budget r0540Packed 540 r0540Den 0 1536 795 := @join r0540Packed 540 r0540Den 0 768 768 200 595 r0540Part0 r0540Part1
private theorem r0540S1536N1172 : Budget r0540Packed 540 r0540Den 1536 1172 620 := @join r0540Packed 540 r0540Den 1536 768 404 595 25 r0540Part2 r0540Part3
private theorem r0540S0N2708 : Budget r0540Packed 540 r0540Den 0 2708 1415 := @join r0540Packed 540 r0540Den 0 1536 1172 795 620 r0540S0N1536 r0540S1536N1172
theorem r0540 : (∑ j : Row, |coeff 540 j|) ≤ 8/10^11 :=
  close_row 540 (p:=r0540Packed) (d:=r0540Den) (b:=1415) r0540Bits r0540Scale (by decide) r0540S0N2708
#print axioms r0540
end HopfSpec.MixedReport.FrozenRows.RowBatch
