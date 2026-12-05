import Round2uBatch2618P0
import Round2uBatch2618P1
import Round2uBatch2618P2
import Round2uBatch2618P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2618S0N1536 : Budget r2618Packed 2618 r2618Den 0 1536 96 := @join r2618Packed 2618 r2618Den 0 768 768 48 48 r2618Part0 r2618Part1
private theorem r2618S1536N1172 : Budget r2618Packed 2618 r2618Den 1536 1172 3569 := @join r2618Packed 2618 r2618Den 1536 768 404 48 3521 r2618Part2 r2618Part3
private theorem r2618S0N2708 : Budget r2618Packed 2618 r2618Den 0 2708 3665 := @join r2618Packed 2618 r2618Den 0 1536 1172 96 3569 r2618S0N1536 r2618S1536N1172
theorem r2618 : (∑ j : Row, |coeff 2618 j|) ≤ 8/10^11 :=
  close_row 2618 (p:=r2618Packed) (d:=r2618Den) (b:=3665) r2618Bits r2618Scale (by decide) r2618S0N2708
#print axioms r2618
end HopfSpec.MixedReport.FrozenRows.RowBatch
