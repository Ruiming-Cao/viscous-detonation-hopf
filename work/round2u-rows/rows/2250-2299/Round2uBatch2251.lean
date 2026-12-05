import Round2uBatch2251P0
import Round2uBatch2251P1
import Round2uBatch2251P2
import Round2uBatch2251P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2251S0N1536 : Budget r2251Packed 2251 r2251Den 0 1536 96 := @join r2251Packed 2251 r2251Den 0 768 768 48 48 r2251Part0 r2251Part1
private theorem r2251S1536N1172 : Budget r2251Packed 2251 r2251Den 1536 1172 170 := @join r2251Packed 2251 r2251Den 1536 768 404 133 37 r2251Part2 r2251Part3
private theorem r2251S0N2708 : Budget r2251Packed 2251 r2251Den 0 2708 266 := @join r2251Packed 2251 r2251Den 0 1536 1172 96 170 r2251S0N1536 r2251S1536N1172
theorem r2251 : (∑ j : Row, |coeff 2251 j|) ≤ 8/10^11 :=
  close_row 2251 (p:=r2251Packed) (d:=r2251Den) (b:=266) r2251Bits r2251Scale (by decide) r2251S0N2708
#print axioms r2251
end HopfSpec.MixedReport.FrozenRows.RowBatch
