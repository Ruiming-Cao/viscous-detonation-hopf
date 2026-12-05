import Round2uBatch2404P0
import Round2uBatch2404P1
import Round2uBatch2404P2
import Round2uBatch2404P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2404S0N1536 : Budget r2404Packed 2404 r2404Den 0 1536 96 := @join r2404Packed 2404 r2404Den 0 768 768 48 48 r2404Part0 r2404Part1
private theorem r2404S1536N1172 : Budget r2404Packed 2404 r2404Den 1536 1172 474 := @join r2404Packed 2404 r2404Den 1536 768 404 48 426 r2404Part2 r2404Part3
private theorem r2404S0N2708 : Budget r2404Packed 2404 r2404Den 0 2708 570 := @join r2404Packed 2404 r2404Den 0 1536 1172 96 474 r2404S0N1536 r2404S1536N1172
theorem r2404 : (∑ j : Row, |coeff 2404 j|) ≤ 8/10^11 :=
  close_row 2404 (p:=r2404Packed) (d:=r2404Den) (b:=570) r2404Bits r2404Scale (by decide) r2404S0N2708
#print axioms r2404
end HopfSpec.MixedReport.FrozenRows.RowBatch
