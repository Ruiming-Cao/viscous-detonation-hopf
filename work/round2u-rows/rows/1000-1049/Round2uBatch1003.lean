import Round2uBatch1003P0
import Round2uBatch1003P1
import Round2uBatch1003P2
import Round2uBatch1003P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1003S0N1536 : Budget r1003Packed 1003 r1003Den 0 1536 625 := @join r1003Packed 1003 r1003Den 0 768 768 48 577 r1003Part0 r1003Part1
private theorem r1003S1536N1172 : Budget r1003Packed 1003 r1003Den 1536 1172 808 := @join r1003Packed 1003 r1003Den 1536 768 404 783 25 r1003Part2 r1003Part3
private theorem r1003S0N2708 : Budget r1003Packed 1003 r1003Den 0 2708 1433 := @join r1003Packed 1003 r1003Den 0 1536 1172 625 808 r1003S0N1536 r1003S1536N1172
theorem r1003 : (∑ j : Row, |coeff 1003 j|) ≤ 8/10^11 :=
  close_row 1003 (p:=r1003Packed) (d:=r1003Den) (b:=1433) r1003Bits r1003Scale (by decide) r1003S0N2708
#print axioms r1003
end HopfSpec.MixedReport.FrozenRows.RowBatch
