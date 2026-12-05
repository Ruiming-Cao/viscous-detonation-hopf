import Round2uBatch2208P0
import Round2uBatch2208P1
import Round2uBatch2208P2
import Round2uBatch2208P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2208S0N1536 : Budget r2208Packed 2208 r2208Den 0 1536 96 := @join r2208Packed 2208 r2208Den 0 768 768 48 48 r2208Part0 r2208Part1
private theorem r2208S1536N1172 : Budget r2208Packed 2208 r2208Den 1536 1172 102 := @join r2208Packed 2208 r2208Den 1536 768 404 76 26 r2208Part2 r2208Part3
private theorem r2208S0N2708 : Budget r2208Packed 2208 r2208Den 0 2708 198 := @join r2208Packed 2208 r2208Den 0 1536 1172 96 102 r2208S0N1536 r2208S1536N1172
theorem r2208 : (∑ j : Row, |coeff 2208 j|) ≤ 8/10^11 :=
  close_row 2208 (p:=r2208Packed) (d:=r2208Den) (b:=198) r2208Bits r2208Scale (by decide) r2208S0N2708
#print axioms r2208
end HopfSpec.MixedReport.FrozenRows.RowBatch
