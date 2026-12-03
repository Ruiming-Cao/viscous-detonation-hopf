import Round2uBatch0513P0
import Round2uBatch0513P1
import Round2uBatch0513P2
import Round2uBatch0513P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0513S0N1536 : Budget r0513Packed 513 r0513Den 0 1536 1789 := @join r0513Packed 513 r0513Den 0 768 768 481 1308 r0513Part0 r0513Part1
private theorem r0513S1536N1172 : Budget r0513Packed 513 r0513Den 1536 1172 1365 := @join r0513Packed 513 r0513Den 1536 768 404 1340 25 r0513Part2 r0513Part3
private theorem r0513S0N2708 : Budget r0513Packed 513 r0513Den 0 2708 3154 := @join r0513Packed 513 r0513Den 0 1536 1172 1789 1365 r0513S0N1536 r0513S1536N1172
theorem r0513 : (∑ j : Row, |coeff 513 j|) ≤ 8/10^11 :=
  close_row 513 (p:=r0513Packed) (d:=r0513Den) (b:=3154) r0513Bits r0513Scale (by decide) r0513S0N2708
#print axioms r0513
end HopfSpec.MixedReport.FrozenRows.RowBatch
