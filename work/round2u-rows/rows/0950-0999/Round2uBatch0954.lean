import Round2uBatch0954P0
import Round2uBatch0954P1
import Round2uBatch0954P2
import Round2uBatch0954P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0954S0N1536 : Budget r0954Packed 954 r0954Den 0 1536 1935 := @join r0954Packed 954 r0954Den 0 768 768 48 1887 r0954Part0 r0954Part1
private theorem r0954S1536N1172 : Budget r0954Packed 954 r0954Den 1536 1172 2379 := @join r0954Packed 954 r0954Den 1536 768 404 2354 25 r0954Part2 r0954Part3
private theorem r0954S0N2708 : Budget r0954Packed 954 r0954Den 0 2708 4314 := @join r0954Packed 954 r0954Den 0 1536 1172 1935 2379 r0954S0N1536 r0954S1536N1172
theorem r0954 : (∑ j : Row, |coeff 954 j|) ≤ 8/10^11 :=
  close_row 954 (p:=r0954Packed) (d:=r0954Den) (b:=4314) r0954Bits r0954Scale (by decide) r0954S0N2708
#print axioms r0954
end HopfSpec.MixedReport.FrozenRows.RowBatch
