import Round2uBatch2601P0
import Round2uBatch2601P1
import Round2uBatch2601P2
import Round2uBatch2601P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2601S0N1536 : Budget r2601Packed 2601 r2601Den 0 1536 96 := @join r2601Packed 2601 r2601Den 0 768 768 48 48 r2601Part0 r2601Part1
private theorem r2601S1536N1172 : Budget r2601Packed 2601 r2601Den 1536 1172 1978 := @join r2601Packed 2601 r2601Den 1536 768 404 48 1930 r2601Part2 r2601Part3
private theorem r2601S0N2708 : Budget r2601Packed 2601 r2601Den 0 2708 2074 := @join r2601Packed 2601 r2601Den 0 1536 1172 96 1978 r2601S0N1536 r2601S1536N1172
theorem r2601 : (∑ j : Row, |coeff 2601 j|) ≤ 8/10^11 :=
  close_row 2601 (p:=r2601Packed) (d:=r2601Den) (b:=2074) r2601Bits r2601Scale (by decide) r2601S0N2708
#print axioms r2601
end HopfSpec.MixedReport.FrozenRows.RowBatch
