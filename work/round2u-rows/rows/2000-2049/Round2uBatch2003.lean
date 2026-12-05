import Round2uBatch2003P0
import Round2uBatch2003P1
import Round2uBatch2003P2
import Round2uBatch2003P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2003S0N1536 : Budget r2003Packed 2003 r2003Den 0 1536 96 := @join r2003Packed 2003 r2003Den 0 768 768 48 48 r2003Part0 r2003Part1
private theorem r2003S1536N1172 : Budget r2003Packed 2003 r2003Den 1536 1172 344 := @join r2003Packed 2003 r2003Den 1536 768 404 319 25 r2003Part2 r2003Part3
private theorem r2003S0N2708 : Budget r2003Packed 2003 r2003Den 0 2708 440 := @join r2003Packed 2003 r2003Den 0 1536 1172 96 344 r2003S0N1536 r2003S1536N1172
theorem r2003 : (∑ j : Row, |coeff 2003 j|) ≤ 8/10^11 :=
  close_row 2003 (p:=r2003Packed) (d:=r2003Den) (b:=440) r2003Bits r2003Scale (by decide) r2003S0N2708
#print axioms r2003
end HopfSpec.MixedReport.FrozenRows.RowBatch
