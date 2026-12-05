import Round2uBatch0894P0
import Round2uBatch0894P1
import Round2uBatch0894P2
import Round2uBatch0894P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0894S0N1536 : Budget r0894Packed 894 r0894Den 0 1536 2078 := @join r0894Packed 894 r0894Den 0 768 768 48 2030 r0894Part0 r0894Part1
private theorem r0894S1536N1172 : Budget r0894Packed 894 r0894Den 1536 1172 2273 := @join r0894Packed 894 r0894Den 1536 768 404 2248 25 r0894Part2 r0894Part3
private theorem r0894S0N2708 : Budget r0894Packed 894 r0894Den 0 2708 4351 := @join r0894Packed 894 r0894Den 0 1536 1172 2078 2273 r0894S0N1536 r0894S1536N1172
theorem r0894 : (∑ j : Row, |coeff 894 j|) ≤ 8/10^11 :=
  close_row 894 (p:=r0894Packed) (d:=r0894Den) (b:=4351) r0894Bits r0894Scale (by decide) r0894S0N2708
#print axioms r0894
end HopfSpec.MixedReport.FrozenRows.RowBatch
