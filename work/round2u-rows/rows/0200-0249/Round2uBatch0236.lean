import Round2uBatch0236P0
import Round2uBatch0236P1
import Round2uBatch0236P2
import Round2uBatch0236P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0236S0N1536 : Budget r0236Packed 236 r0236Den 0 1536 978 := @join r0236Packed 236 r0236Den 0 768 768 393 585 r0236Part0 r0236Part1
private theorem r0236S1536N1172 : Budget r0236Packed 236 r0236Den 1536 1172 625 := @join r0236Packed 236 r0236Den 1536 768 404 600 25 r0236Part2 r0236Part3
private theorem r0236S0N2708 : Budget r0236Packed 236 r0236Den 0 2708 1603 := @join r0236Packed 236 r0236Den 0 1536 1172 978 625 r0236S0N1536 r0236S1536N1172
theorem r0236 : (∑ j : Row, |coeff 236 j|) ≤ 8/10^11 :=
  close_row 236 (p:=r0236Packed) (d:=r0236Den) (b:=1603) r0236Bits r0236Scale (by decide) r0236S0N2708
#print axioms r0236
end HopfSpec.MixedReport.FrozenRows.RowBatch
