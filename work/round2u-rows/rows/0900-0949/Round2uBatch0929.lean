import Round2uBatch0929P0
import Round2uBatch0929P1
import Round2uBatch0929P2
import Round2uBatch0929P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0929S0N1536 : Budget r0929Packed 929 r0929Den 0 1536 1221 := @join r0929Packed 929 r0929Den 0 768 768 48 1173 r0929Part0 r0929Part1
private theorem r0929S1536N1172 : Budget r0929Packed 929 r0929Den 1536 1172 1275 := @join r0929Packed 929 r0929Den 1536 768 404 1250 25 r0929Part2 r0929Part3
private theorem r0929S0N2708 : Budget r0929Packed 929 r0929Den 0 2708 2496 := @join r0929Packed 929 r0929Den 0 1536 1172 1221 1275 r0929S0N1536 r0929S1536N1172
theorem r0929 : (∑ j : Row, |coeff 929 j|) ≤ 8/10^11 :=
  close_row 929 (p:=r0929Packed) (d:=r0929Den) (b:=2496) r0929Bits r0929Scale (by decide) r0929S0N2708
#print axioms r0929
end HopfSpec.MixedReport.FrozenRows.RowBatch
