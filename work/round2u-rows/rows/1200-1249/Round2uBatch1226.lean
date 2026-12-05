import Round2uBatch1226P0
import Round2uBatch1226P1
import Round2uBatch1226P2
import Round2uBatch1226P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1226S0N1536 : Budget r1226Packed 1226 r1226Den 0 1536 1146 := @join r1226Packed 1226 r1226Den 0 768 768 48 1098 r1226Part0 r1226Part1
private theorem r1226S1536N1172 : Budget r1226Packed 1226 r1226Den 1536 1172 2276 := @join r1226Packed 1226 r1226Den 1536 768 404 2251 25 r1226Part2 r1226Part3
private theorem r1226S0N2708 : Budget r1226Packed 1226 r1226Den 0 2708 3422 := @join r1226Packed 1226 r1226Den 0 1536 1172 1146 2276 r1226S0N1536 r1226S1536N1172
theorem r1226 : (∑ j : Row, |coeff 1226 j|) ≤ 8/10^11 :=
  close_row 1226 (p:=r1226Packed) (d:=r1226Den) (b:=3422) r1226Bits r1226Scale (by decide) r1226S0N2708
#print axioms r1226
end HopfSpec.MixedReport.FrozenRows.RowBatch
