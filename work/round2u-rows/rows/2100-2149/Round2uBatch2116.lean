import Round2uBatch2116P0
import Round2uBatch2116P1
import Round2uBatch2116P2
import Round2uBatch2116P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2116S0N1536 : Budget r2116Packed 2116 r2116Den 0 1536 96 := @join r2116Packed 2116 r2116Den 0 768 768 48 48 r2116Part0 r2116Part1
private theorem r2116S1536N1172 : Budget r2116Packed 2116 r2116Den 1536 1172 135 := @join r2116Packed 2116 r2116Den 1536 768 404 110 25 r2116Part2 r2116Part3
private theorem r2116S0N2708 : Budget r2116Packed 2116 r2116Den 0 2708 231 := @join r2116Packed 2116 r2116Den 0 1536 1172 96 135 r2116S0N1536 r2116S1536N1172
theorem r2116 : (∑ j : Row, |coeff 2116 j|) ≤ 8/10^11 :=
  close_row 2116 (p:=r2116Packed) (d:=r2116Den) (b:=231) r2116Bits r2116Scale (by decide) r2116S0N2708
#print axioms r2116
end HopfSpec.MixedReport.FrozenRows.RowBatch
