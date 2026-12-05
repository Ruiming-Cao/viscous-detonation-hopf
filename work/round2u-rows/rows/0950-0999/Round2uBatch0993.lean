import Round2uBatch0993P0
import Round2uBatch0993P1
import Round2uBatch0993P2
import Round2uBatch0993P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0993S0N1536 : Budget r0993Packed 993 r0993Den 0 1536 1120 := @join r0993Packed 993 r0993Den 0 768 768 48 1072 r0993Part0 r0993Part1
private theorem r0993S1536N1172 : Budget r0993Packed 993 r0993Den 1536 1172 1320 := @join r0993Packed 993 r0993Den 1536 768 404 1295 25 r0993Part2 r0993Part3
private theorem r0993S0N2708 : Budget r0993Packed 993 r0993Den 0 2708 2440 := @join r0993Packed 993 r0993Den 0 1536 1172 1120 1320 r0993S0N1536 r0993S1536N1172
theorem r0993 : (∑ j : Row, |coeff 993 j|) ≤ 8/10^11 :=
  close_row 993 (p:=r0993Packed) (d:=r0993Den) (b:=2440) r0993Bits r0993Scale (by decide) r0993S0N2708
#print axioms r0993
end HopfSpec.MixedReport.FrozenRows.RowBatch
