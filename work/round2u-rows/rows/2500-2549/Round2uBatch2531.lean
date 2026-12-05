import Round2uBatch2531P0
import Round2uBatch2531P1
import Round2uBatch2531P2
import Round2uBatch2531P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2531S0N1536 : Budget r2531Packed 2531 r2531Den 0 1536 96 := @join r2531Packed 2531 r2531Den 0 768 768 48 48 r2531Part0 r2531Part1
private theorem r2531S1536N1172 : Budget r2531Packed 2531 r2531Den 1536 1172 1115 := @join r2531Packed 2531 r2531Den 1536 768 404 48 1067 r2531Part2 r2531Part3
private theorem r2531S0N2708 : Budget r2531Packed 2531 r2531Den 0 2708 1211 := @join r2531Packed 2531 r2531Den 0 1536 1172 96 1115 r2531S0N1536 r2531S1536N1172
theorem r2531 : (∑ j : Row, |coeff 2531 j|) ≤ 8/10^11 :=
  close_row 2531 (p:=r2531Packed) (d:=r2531Den) (b:=1211) r2531Bits r2531Scale (by decide) r2531S0N2708
#print axioms r2531
end HopfSpec.MixedReport.FrozenRows.RowBatch
