import Round2uBatch2493P0
import Round2uBatch2493P1
import Round2uBatch2493P2
import Round2uBatch2493P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2493S0N1536 : Budget r2493Packed 2493 r2493Den 0 1536 96 := @join r2493Packed 2493 r2493Den 0 768 768 48 48 r2493Part0 r2493Part1
private theorem r2493S1536N1172 : Budget r2493Packed 2493 r2493Den 1536 1172 3481 := @join r2493Packed 2493 r2493Den 1536 768 404 48 3433 r2493Part2 r2493Part3
private theorem r2493S0N2708 : Budget r2493Packed 2493 r2493Den 0 2708 3577 := @join r2493Packed 2493 r2493Den 0 1536 1172 96 3481 r2493S0N1536 r2493S1536N1172
theorem r2493 : (∑ j : Row, |coeff 2493 j|) ≤ 8/10^11 :=
  close_row 2493 (p:=r2493Packed) (d:=r2493Den) (b:=3577) r2493Bits r2493Scale (by decide) r2493S0N2708
#print axioms r2493
end HopfSpec.MixedReport.FrozenRows.RowBatch
