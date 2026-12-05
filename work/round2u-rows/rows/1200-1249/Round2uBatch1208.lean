import Round2uBatch1208P0
import Round2uBatch1208P1
import Round2uBatch1208P2
import Round2uBatch1208P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1208S0N1536 : Budget r1208Packed 1208 r1208Den 0 1536 362 := @join r1208Packed 1208 r1208Den 0 768 768 48 314 r1208Part0 r1208Part1
private theorem r1208S1536N1172 : Budget r1208Packed 1208 r1208Den 1536 1172 582 := @join r1208Packed 1208 r1208Den 1536 768 404 557 25 r1208Part2 r1208Part3
private theorem r1208S0N2708 : Budget r1208Packed 1208 r1208Den 0 2708 944 := @join r1208Packed 1208 r1208Den 0 1536 1172 362 582 r1208S0N1536 r1208S1536N1172
theorem r1208 : (∑ j : Row, |coeff 1208 j|) ≤ 8/10^11 :=
  close_row 1208 (p:=r1208Packed) (d:=r1208Den) (b:=944) r1208Bits r1208Scale (by decide) r1208S0N2708
#print axioms r1208
end HopfSpec.MixedReport.FrozenRows.RowBatch
