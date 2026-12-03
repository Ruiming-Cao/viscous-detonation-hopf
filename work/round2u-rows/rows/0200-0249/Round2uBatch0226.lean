import Round2uBatch0226P0
import Round2uBatch0226P1
import Round2uBatch0226P2
import Round2uBatch0226P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0226S0N1536 : Budget r0226Packed 226 r0226Den 0 1536 3925 := @join r0226Packed 226 r0226Den 0 768 768 1681 2244 r0226Part0 r0226Part1
private theorem r0226S1536N1172 : Budget r0226Packed 226 r0226Den 1536 1172 2392 := @join r0226Packed 226 r0226Den 1536 768 404 2366 26 r0226Part2 r0226Part3
private theorem r0226S0N2708 : Budget r0226Packed 226 r0226Den 0 2708 6317 := @join r0226Packed 226 r0226Den 0 1536 1172 3925 2392 r0226S0N1536 r0226S1536N1172
theorem r0226 : (∑ j : Row, |coeff 226 j|) ≤ 8/10^11 :=
  close_row 226 (p:=r0226Packed) (d:=r0226Den) (b:=6317) r0226Bits r0226Scale (by decide) r0226S0N2708
#print axioms r0226
end HopfSpec.MixedReport.FrozenRows.RowBatch
