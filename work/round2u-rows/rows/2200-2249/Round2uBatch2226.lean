import Round2uBatch2226P0
import Round2uBatch2226P1
import Round2uBatch2226P2
import Round2uBatch2226P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2226S0N1536 : Budget r2226Packed 2226 r2226Den 0 1536 96 := @join r2226Packed 2226 r2226Den 0 768 768 48 48 r2226Part0 r2226Part1
private theorem r2226S1536N1172 : Budget r2226Packed 2226 r2226Den 1536 1172 230 := @join r2226Packed 2226 r2226Den 1536 768 404 181 49 r2226Part2 r2226Part3
private theorem r2226S0N2708 : Budget r2226Packed 2226 r2226Den 0 2708 326 := @join r2226Packed 2226 r2226Den 0 1536 1172 96 230 r2226S0N1536 r2226S1536N1172
theorem r2226 : (∑ j : Row, |coeff 2226 j|) ≤ 8/10^11 :=
  close_row 2226 (p:=r2226Packed) (d:=r2226Den) (b:=326) r2226Bits r2226Scale (by decide) r2226S0N2708
#print axioms r2226
end HopfSpec.MixedReport.FrozenRows.RowBatch
