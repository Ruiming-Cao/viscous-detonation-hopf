import Round2uBatch2048P0
import Round2uBatch2048P1
import Round2uBatch2048P2
import Round2uBatch2048P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2048S0N1536 : Budget r2048Packed 2048 r2048Den 0 1536 96 := @join r2048Packed 2048 r2048Den 0 768 768 48 48 r2048Part0 r2048Part1
private theorem r2048S1536N1172 : Budget r2048Packed 2048 r2048Den 1536 1172 205 := @join r2048Packed 2048 r2048Den 1536 768 404 180 25 r2048Part2 r2048Part3
private theorem r2048S0N2708 : Budget r2048Packed 2048 r2048Den 0 2708 301 := @join r2048Packed 2048 r2048Den 0 1536 1172 96 205 r2048S0N1536 r2048S1536N1172
theorem r2048 : (∑ j : Row, |coeff 2048 j|) ≤ 8/10^11 :=
  close_row 2048 (p:=r2048Packed) (d:=r2048Den) (b:=301) r2048Bits r2048Scale (by decide) r2048S0N2708
#print axioms r2048
end HopfSpec.MixedReport.FrozenRows.RowBatch
