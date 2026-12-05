import Round2uBatch2419P0
import Round2uBatch2419P1
import Round2uBatch2419P2
import Round2uBatch2419P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2419S0N1536 : Budget r2419Packed 2419 r2419Den 0 1536 96 := @join r2419Packed 2419 r2419Den 0 768 768 48 48 r2419Part0 r2419Part1
private theorem r2419S1536N1172 : Budget r2419Packed 2419 r2419Den 1536 1172 1026 := @join r2419Packed 2419 r2419Den 1536 768 404 48 978 r2419Part2 r2419Part3
private theorem r2419S0N2708 : Budget r2419Packed 2419 r2419Den 0 2708 1122 := @join r2419Packed 2419 r2419Den 0 1536 1172 96 1026 r2419S0N1536 r2419S1536N1172
theorem r2419 : (∑ j : Row, |coeff 2419 j|) ≤ 8/10^11 :=
  close_row 2419 (p:=r2419Packed) (d:=r2419Den) (b:=1122) r2419Bits r2419Scale (by decide) r2419S0N2708
#print axioms r2419
end HopfSpec.MixedReport.FrozenRows.RowBatch
