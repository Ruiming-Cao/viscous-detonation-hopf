import Round2uBatch0974P0
import Round2uBatch0974P1
import Round2uBatch0974P2
import Round2uBatch0974P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0974S0N1536 : Budget r0974Packed 974 r0974Den 0 1536 1924 := @join r0974Packed 974 r0974Den 0 768 768 48 1876 r0974Part0 r0974Part1
private theorem r0974S1536N1172 : Budget r0974Packed 974 r0974Den 1536 1172 2240 := @join r0974Packed 974 r0974Den 1536 768 404 2214 26 r0974Part2 r0974Part3
private theorem r0974S0N2708 : Budget r0974Packed 974 r0974Den 0 2708 4164 := @join r0974Packed 974 r0974Den 0 1536 1172 1924 2240 r0974S0N1536 r0974S1536N1172
theorem r0974 : (∑ j : Row, |coeff 974 j|) ≤ 8/10^11 :=
  close_row 974 (p:=r0974Packed) (d:=r0974Den) (b:=4164) r0974Bits r0974Scale (by decide) r0974S0N2708
#print axioms r0974
end HopfSpec.MixedReport.FrozenRows.RowBatch
