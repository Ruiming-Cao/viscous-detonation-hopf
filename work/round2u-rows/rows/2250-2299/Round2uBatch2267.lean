import Round2uBatch2267P0
import Round2uBatch2267P1
import Round2uBatch2267P2
import Round2uBatch2267P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2267S0N1536 : Budget r2267Packed 2267 r2267Den 0 1536 96 := @join r2267Packed 2267 r2267Den 0 768 768 48 48 r2267Part0 r2267Part1
private theorem r2267S1536N1172 : Budget r2267Packed 2267 r2267Den 1536 1172 168 := @join r2267Packed 2267 r2267Den 1536 768 404 123 45 r2267Part2 r2267Part3
private theorem r2267S0N2708 : Budget r2267Packed 2267 r2267Den 0 2708 264 := @join r2267Packed 2267 r2267Den 0 1536 1172 96 168 r2267S0N1536 r2267S1536N1172
theorem r2267 : (∑ j : Row, |coeff 2267 j|) ≤ 8/10^11 :=
  close_row 2267 (p:=r2267Packed) (d:=r2267Den) (b:=264) r2267Bits r2267Scale (by decide) r2267S0N2708
#print axioms r2267
end HopfSpec.MixedReport.FrozenRows.RowBatch
