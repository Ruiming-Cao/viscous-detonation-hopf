import Round2uBatch2021P0
import Round2uBatch2021P1
import Round2uBatch2021P2
import Round2uBatch2021P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2021S0N1536 : Budget r2021Packed 2021 r2021Den 0 1536 96 := @join r2021Packed 2021 r2021Den 0 768 768 48 48 r2021Part0 r2021Part1
private theorem r2021S1536N1172 : Budget r2021Packed 2021 r2021Den 1536 1172 454 := @join r2021Packed 2021 r2021Den 1536 768 404 429 25 r2021Part2 r2021Part3
private theorem r2021S0N2708 : Budget r2021Packed 2021 r2021Den 0 2708 550 := @join r2021Packed 2021 r2021Den 0 1536 1172 96 454 r2021S0N1536 r2021S1536N1172
theorem r2021 : (∑ j : Row, |coeff 2021 j|) ≤ 8/10^11 :=
  close_row 2021 (p:=r2021Packed) (d:=r2021Den) (b:=550) r2021Bits r2021Scale (by decide) r2021S0N2708
#print axioms r2021
end HopfSpec.MixedReport.FrozenRows.RowBatch
