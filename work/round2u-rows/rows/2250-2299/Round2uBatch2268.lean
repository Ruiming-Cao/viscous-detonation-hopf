import Round2uBatch2268P0
import Round2uBatch2268P1
import Round2uBatch2268P2
import Round2uBatch2268P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2268S0N1536 : Budget r2268Packed 2268 r2268Den 0 1536 96 := @join r2268Packed 2268 r2268Den 0 768 768 48 48 r2268Part0 r2268Part1
private theorem r2268S1536N1172 : Budget r2268Packed 2268 r2268Den 1536 1172 110 := @join r2268Packed 2268 r2268Den 1536 768 404 70 40 r2268Part2 r2268Part3
private theorem r2268S0N2708 : Budget r2268Packed 2268 r2268Den 0 2708 206 := @join r2268Packed 2268 r2268Den 0 1536 1172 96 110 r2268S0N1536 r2268S1536N1172
theorem r2268 : (∑ j : Row, |coeff 2268 j|) ≤ 8/10^11 :=
  close_row 2268 (p:=r2268Packed) (d:=r2268Den) (b:=206) r2268Bits r2268Scale (by decide) r2268S0N2708
#print axioms r2268
end HopfSpec.MixedReport.FrozenRows.RowBatch
