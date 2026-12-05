import Round2uBatch1256P0
import Round2uBatch1256P1
import Round2uBatch1256P2
import Round2uBatch1256P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1256S0N1536 : Budget r1256Packed 1256 r1256Den 0 1536 330 := @join r1256Packed 1256 r1256Den 0 768 768 48 282 r1256Part0 r1256Part1
private theorem r1256S1536N1172 : Budget r1256Packed 1256 r1256Den 1536 1172 624 := @join r1256Packed 1256 r1256Den 1536 768 404 599 25 r1256Part2 r1256Part3
private theorem r1256S0N2708 : Budget r1256Packed 1256 r1256Den 0 2708 954 := @join r1256Packed 1256 r1256Den 0 1536 1172 330 624 r1256S0N1536 r1256S1536N1172
theorem r1256 : (∑ j : Row, |coeff 1256 j|) ≤ 8/10^11 :=
  close_row 1256 (p:=r1256Packed) (d:=r1256Den) (b:=954) r1256Bits r1256Scale (by decide) r1256S0N2708
#print axioms r1256
end HopfSpec.MixedReport.FrozenRows.RowBatch
