import Round2uBatch2489P0
import Round2uBatch2489P1
import Round2uBatch2489P2
import Round2uBatch2489P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2489S0N1536 : Budget r2489Packed 2489 r2489Den 0 1536 96 := @join r2489Packed 2489 r2489Den 0 768 768 48 48 r2489Part0 r2489Part1
private theorem r2489S1536N1172 : Budget r2489Packed 2489 r2489Den 1536 1172 3894 := @join r2489Packed 2489 r2489Den 1536 768 404 48 3846 r2489Part2 r2489Part3
private theorem r2489S0N2708 : Budget r2489Packed 2489 r2489Den 0 2708 3990 := @join r2489Packed 2489 r2489Den 0 1536 1172 96 3894 r2489S0N1536 r2489S1536N1172
theorem r2489 : (∑ j : Row, |coeff 2489 j|) ≤ 8/10^11 :=
  close_row 2489 (p:=r2489Packed) (d:=r2489Den) (b:=3990) r2489Bits r2489Scale (by decide) r2489S0N2708
#print axioms r2489
end HopfSpec.MixedReport.FrozenRows.RowBatch
