import Round2uBatch0287P0
import Round2uBatch0287P1
import Round2uBatch0287P2
import Round2uBatch0287P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0287S0N1536 : Budget r0287Packed 287 r0287Den 0 1536 1270 := @join r0287Packed 287 r0287Den 0 768 768 521 749 r0287Part0 r0287Part1
private theorem r0287S1536N1172 : Budget r0287Packed 287 r0287Den 1536 1172 791 := @join r0287Packed 287 r0287Den 1536 768 404 766 25 r0287Part2 r0287Part3
private theorem r0287S0N2708 : Budget r0287Packed 287 r0287Den 0 2708 2061 := @join r0287Packed 287 r0287Den 0 1536 1172 1270 791 r0287S0N1536 r0287S1536N1172
theorem r0287 : (∑ j : Row, |coeff 287 j|) ≤ 8/10^11 :=
  close_row 287 (p:=r0287Packed) (d:=r0287Den) (b:=2061) r0287Bits r0287Scale (by decide) r0287S0N2708
#print axioms r0287
end HopfSpec.MixedReport.FrozenRows.RowBatch
