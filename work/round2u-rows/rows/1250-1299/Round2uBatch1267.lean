import Round2uBatch1267P0
import Round2uBatch1267P1
import Round2uBatch1267P2
import Round2uBatch1267P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1267S0N1536 : Budget r1267Packed 1267 r1267Den 0 1536 406 := @join r1267Packed 1267 r1267Den 0 768 768 48 358 r1267Part0 r1267Part1
private theorem r1267S1536N1172 : Budget r1267Packed 1267 r1267Den 1536 1172 817 := @join r1267Packed 1267 r1267Den 1536 768 404 792 25 r1267Part2 r1267Part3
private theorem r1267S0N2708 : Budget r1267Packed 1267 r1267Den 0 2708 1223 := @join r1267Packed 1267 r1267Den 0 1536 1172 406 817 r1267S0N1536 r1267S1536N1172
theorem r1267 : (∑ j : Row, |coeff 1267 j|) ≤ 8/10^11 :=
  close_row 1267 (p:=r1267Packed) (d:=r1267Den) (b:=1223) r1267Bits r1267Scale (by decide) r1267S0N2708
#print axioms r1267
end HopfSpec.MixedReport.FrozenRows.RowBatch
