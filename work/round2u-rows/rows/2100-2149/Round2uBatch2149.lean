import Round2uBatch2149P0
import Round2uBatch2149P1
import Round2uBatch2149P2
import Round2uBatch2149P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2149S0N1536 : Budget r2149Packed 2149 r2149Den 0 1536 96 := @join r2149Packed 2149 r2149Den 0 768 768 48 48 r2149Part0 r2149Part1
private theorem r2149S1536N1172 : Budget r2149Packed 2149 r2149Den 1536 1172 195 := @join r2149Packed 2149 r2149Den 1536 768 404 170 25 r2149Part2 r2149Part3
private theorem r2149S0N2708 : Budget r2149Packed 2149 r2149Den 0 2708 291 := @join r2149Packed 2149 r2149Den 0 1536 1172 96 195 r2149S0N1536 r2149S1536N1172
theorem r2149 : (∑ j : Row, |coeff 2149 j|) ≤ 8/10^11 :=
  close_row 2149 (p:=r2149Packed) (d:=r2149Den) (b:=291) r2149Bits r2149Scale (by decide) r2149S0N2708
#print axioms r2149
end HopfSpec.MixedReport.FrozenRows.RowBatch
