import Round2uBatch2033P0
import Round2uBatch2033P1
import Round2uBatch2033P2
import Round2uBatch2033P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2033S0N1536 : Budget r2033Packed 2033 r2033Den 0 1536 96 := @join r2033Packed 2033 r2033Den 0 768 768 48 48 r2033Part0 r2033Part1
private theorem r2033S1536N1172 : Budget r2033Packed 2033 r2033Den 1536 1172 455 := @join r2033Packed 2033 r2033Den 1536 768 404 430 25 r2033Part2 r2033Part3
private theorem r2033S0N2708 : Budget r2033Packed 2033 r2033Den 0 2708 551 := @join r2033Packed 2033 r2033Den 0 1536 1172 96 455 r2033S0N1536 r2033S1536N1172
theorem r2033 : (∑ j : Row, |coeff 2033 j|) ≤ 8/10^11 :=
  close_row 2033 (p:=r2033Packed) (d:=r2033Den) (b:=551) r2033Bits r2033Scale (by decide) r2033S0N2708
#print axioms r2033
end HopfSpec.MixedReport.FrozenRows.RowBatch
