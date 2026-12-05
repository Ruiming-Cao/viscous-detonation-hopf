import Round2uBatch1601P0
import Round2uBatch1601P1
import Round2uBatch1601P2
import Round2uBatch1601P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1601S0N1536 : Budget r1601Packed 1601 r1601Den 0 1536 96 := @join r1601Packed 1601 r1601Den 0 768 768 48 48 r1601Part0 r1601Part1
private theorem r1601S1536N1172 : Budget r1601Packed 1601 r1601Den 1536 1172 1235 := @join r1601Packed 1601 r1601Den 1536 768 404 1210 25 r1601Part2 r1601Part3
private theorem r1601S0N2708 : Budget r1601Packed 1601 r1601Den 0 2708 1331 := @join r1601Packed 1601 r1601Den 0 1536 1172 96 1235 r1601S0N1536 r1601S1536N1172
theorem r1601 : (∑ j : Row, |coeff 1601 j|) ≤ 8/10^11 :=
  close_row 1601 (p:=r1601Packed) (d:=r1601Den) (b:=1331) r1601Bits r1601Scale (by decide) r1601S0N2708
#print axioms r1601
end HopfSpec.MixedReport.FrozenRows.RowBatch
