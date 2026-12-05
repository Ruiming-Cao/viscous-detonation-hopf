import Round2uBatch2228P0
import Round2uBatch2228P1
import Round2uBatch2228P2
import Round2uBatch2228P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2228S0N1536 : Budget r2228Packed 2228 r2228Den 0 1536 96 := @join r2228Packed 2228 r2228Den 0 768 768 48 48 r2228Part0 r2228Part1
private theorem r2228S1536N1172 : Budget r2228Packed 2228 r2228Den 1536 1172 110 := @join r2228Packed 2228 r2228Den 1536 768 404 83 27 r2228Part2 r2228Part3
private theorem r2228S0N2708 : Budget r2228Packed 2228 r2228Den 0 2708 206 := @join r2228Packed 2228 r2228Den 0 1536 1172 96 110 r2228S0N1536 r2228S1536N1172
theorem r2228 : (∑ j : Row, |coeff 2228 j|) ≤ 8/10^11 :=
  close_row 2228 (p:=r2228Packed) (d:=r2228Den) (b:=206) r2228Bits r2228Scale (by decide) r2228S0N2708
#print axioms r2228
end HopfSpec.MixedReport.FrozenRows.RowBatch
