import Round2uBatch1451P0
import Round2uBatch1451P1
import Round2uBatch1451P2
import Round2uBatch1451P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1451S0N1536 : Budget r1451Packed 1451 r1451Den 0 1536 210 := @join r1451Packed 1451 r1451Den 0 768 768 48 162 r1451Part0 r1451Part1
private theorem r1451S1536N1172 : Budget r1451Packed 1451 r1451Den 1536 1172 758 := @join r1451Packed 1451 r1451Den 1536 768 404 733 25 r1451Part2 r1451Part3
private theorem r1451S0N2708 : Budget r1451Packed 1451 r1451Den 0 2708 968 := @join r1451Packed 1451 r1451Den 0 1536 1172 210 758 r1451S0N1536 r1451S1536N1172
theorem r1451 : (∑ j : Row, |coeff 1451 j|) ≤ 8/10^11 :=
  close_row 1451 (p:=r1451Packed) (d:=r1451Den) (b:=968) r1451Bits r1451Scale (by decide) r1451S0N2708
#print axioms r1451
end HopfSpec.MixedReport.FrozenRows.RowBatch
