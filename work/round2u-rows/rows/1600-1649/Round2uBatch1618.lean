import Round2uBatch1618P0
import Round2uBatch1618P1
import Round2uBatch1618P2
import Round2uBatch1618P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1618S0N1536 : Budget r1618Packed 1618 r1618Den 0 1536 96 := @join r1618Packed 1618 r1618Den 0 768 768 48 48 r1618Part0 r1618Part1
private theorem r1618S1536N1172 : Budget r1618Packed 1618 r1618Den 1536 1172 2090 := @join r1618Packed 1618 r1618Den 1536 768 404 2065 25 r1618Part2 r1618Part3
private theorem r1618S0N2708 : Budget r1618Packed 1618 r1618Den 0 2708 2186 := @join r1618Packed 1618 r1618Den 0 1536 1172 96 2090 r1618S0N1536 r1618S1536N1172
theorem r1618 : (∑ j : Row, |coeff 1618 j|) ≤ 8/10^11 :=
  close_row 1618 (p:=r1618Packed) (d:=r1618Den) (b:=2186) r1618Bits r1618Scale (by decide) r1618S0N2708
#print axioms r1618
end HopfSpec.MixedReport.FrozenRows.RowBatch
