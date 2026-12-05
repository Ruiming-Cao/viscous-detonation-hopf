import Round2uBatch2055P0
import Round2uBatch2055P1
import Round2uBatch2055P2
import Round2uBatch2055P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2055S0N1536 : Budget r2055Packed 2055 r2055Den 0 1536 96 := @join r2055Packed 2055 r2055Den 0 768 768 48 48 r2055Part0 r2055Part1
private theorem r2055S1536N1172 : Budget r2055Packed 2055 r2055Den 1536 1172 268 := @join r2055Packed 2055 r2055Den 1536 768 404 243 25 r2055Part2 r2055Part3
private theorem r2055S0N2708 : Budget r2055Packed 2055 r2055Den 0 2708 364 := @join r2055Packed 2055 r2055Den 0 1536 1172 96 268 r2055S0N1536 r2055S1536N1172
theorem r2055 : (∑ j : Row, |coeff 2055 j|) ≤ 8/10^11 :=
  close_row 2055 (p:=r2055Packed) (d:=r2055Den) (b:=364) r2055Bits r2055Scale (by decide) r2055S0N2708
#print axioms r2055
end HopfSpec.MixedReport.FrozenRows.RowBatch
