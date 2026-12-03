import Round2uBatch0618P0
import Round2uBatch0618P1
import Round2uBatch0618P2
import Round2uBatch0618P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0618S0N1536 : Budget r0618Packed 618 r0618Den 0 1536 2767 := @join r0618Packed 618 r0618Den 0 768 768 520 2247 r0618Part0 r0618Part1
private theorem r0618S1536N1172 : Budget r0618Packed 618 r0618Den 1536 1172 2304 := @join r0618Packed 618 r0618Den 1536 768 404 2278 26 r0618Part2 r0618Part3
private theorem r0618S0N2708 : Budget r0618Packed 618 r0618Den 0 2708 5071 := @join r0618Packed 618 r0618Den 0 1536 1172 2767 2304 r0618S0N1536 r0618S1536N1172
theorem r0618 : (∑ j : Row, |coeff 618 j|) ≤ 8/10^11 :=
  close_row 618 (p:=r0618Packed) (d:=r0618Den) (b:=5071) r0618Bits r0618Scale (by decide) r0618S0N2708
#print axioms r0618
end HopfSpec.MixedReport.FrozenRows.RowBatch
