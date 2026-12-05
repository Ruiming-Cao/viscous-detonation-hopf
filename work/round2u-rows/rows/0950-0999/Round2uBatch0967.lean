import Round2uBatch0967P0
import Round2uBatch0967P1
import Round2uBatch0967P2
import Round2uBatch0967P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0967S0N1536 : Budget r0967Packed 967 r0967Den 0 1536 672 := @join r0967Packed 967 r0967Den 0 768 768 48 624 r0967Part0 r0967Part1
private theorem r0967S1536N1172 : Budget r0967Packed 967 r0967Den 1536 1172 823 := @join r0967Packed 967 r0967Den 1536 768 404 798 25 r0967Part2 r0967Part3
private theorem r0967S0N2708 : Budget r0967Packed 967 r0967Den 0 2708 1495 := @join r0967Packed 967 r0967Den 0 1536 1172 672 823 r0967S0N1536 r0967S1536N1172
theorem r0967 : (∑ j : Row, |coeff 967 j|) ≤ 8/10^11 :=
  close_row 967 (p:=r0967Packed) (d:=r0967Den) (b:=1495) r0967Bits r0967Scale (by decide) r0967S0N2708
#print axioms r0967
end HopfSpec.MixedReport.FrozenRows.RowBatch
