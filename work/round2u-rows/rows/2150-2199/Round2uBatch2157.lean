import Round2uBatch2157P0
import Round2uBatch2157P1
import Round2uBatch2157P2
import Round2uBatch2157P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2157S0N1536 : Budget r2157Packed 2157 r2157Den 0 1536 96 := @join r2157Packed 2157 r2157Den 0 768 768 48 48 r2157Part0 r2157Part1
private theorem r2157S1536N1172 : Budget r2157Packed 2157 r2157Den 1536 1172 176 := @join r2157Packed 2157 r2157Den 1536 768 404 151 25 r2157Part2 r2157Part3
private theorem r2157S0N2708 : Budget r2157Packed 2157 r2157Den 0 2708 272 := @join r2157Packed 2157 r2157Den 0 1536 1172 96 176 r2157S0N1536 r2157S1536N1172
theorem r2157 : (∑ j : Row, |coeff 2157 j|) ≤ 8/10^11 :=
  close_row 2157 (p:=r2157Packed) (d:=r2157Den) (b:=272) r2157Bits r2157Scale (by decide) r2157S0N2708
#print axioms r2157
end HopfSpec.MixedReport.FrozenRows.RowBatch
