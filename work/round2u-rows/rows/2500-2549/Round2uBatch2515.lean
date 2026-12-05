import Round2uBatch2515P0
import Round2uBatch2515P1
import Round2uBatch2515P2
import Round2uBatch2515P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2515S0N1536 : Budget r2515Packed 2515 r2515Den 0 1536 96 := @join r2515Packed 2515 r2515Den 0 768 768 48 48 r2515Part0 r2515Part1
private theorem r2515S1536N1172 : Budget r2515Packed 2515 r2515Den 1536 1172 1317 := @join r2515Packed 2515 r2515Den 1536 768 404 48 1269 r2515Part2 r2515Part3
private theorem r2515S0N2708 : Budget r2515Packed 2515 r2515Den 0 2708 1413 := @join r2515Packed 2515 r2515Den 0 1536 1172 96 1317 r2515S0N1536 r2515S1536N1172
theorem r2515 : (∑ j : Row, |coeff 2515 j|) ≤ 8/10^11 :=
  close_row 2515 (p:=r2515Packed) (d:=r2515Den) (b:=1413) r2515Bits r2515Scale (by decide) r2515S0N2708
#print axioms r2515
end HopfSpec.MixedReport.FrozenRows.RowBatch
