import Round2uBatch2218P0
import Round2uBatch2218P1
import Round2uBatch2218P2
import Round2uBatch2218P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2218S0N1536 : Budget r2218Packed 2218 r2218Den 0 1536 96 := @join r2218Packed 2218 r2218Den 0 768 768 48 48 r2218Part0 r2218Part1
private theorem r2218S1536N1172 : Budget r2218Packed 2218 r2218Den 1536 1172 257 := @join r2218Packed 2218 r2218Den 1536 768 404 214 43 r2218Part2 r2218Part3
private theorem r2218S0N2708 : Budget r2218Packed 2218 r2218Den 0 2708 353 := @join r2218Packed 2218 r2218Den 0 1536 1172 96 257 r2218S0N1536 r2218S1536N1172
theorem r2218 : (∑ j : Row, |coeff 2218 j|) ≤ 8/10^11 :=
  close_row 2218 (p:=r2218Packed) (d:=r2218Den) (b:=353) r2218Bits r2218Scale (by decide) r2218S0N2708
#print axioms r2218
end HopfSpec.MixedReport.FrozenRows.RowBatch
