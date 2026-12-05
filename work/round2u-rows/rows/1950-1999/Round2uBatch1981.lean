import Round2uBatch1981P0
import Round2uBatch1981P1
import Round2uBatch1981P2
import Round2uBatch1981P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1981S0N1536 : Budget r1981Packed 1981 r1981Den 0 1536 96 := @join r1981Packed 1981 r1981Den 0 768 768 48 48 r1981Part0 r1981Part1
private theorem r1981S1536N1172 : Budget r1981Packed 1981 r1981Den 1536 1172 503 := @join r1981Packed 1981 r1981Den 1536 768 404 478 25 r1981Part2 r1981Part3
private theorem r1981S0N2708 : Budget r1981Packed 1981 r1981Den 0 2708 599 := @join r1981Packed 1981 r1981Den 0 1536 1172 96 503 r1981S0N1536 r1981S1536N1172
theorem r1981 : (∑ j : Row, |coeff 1981 j|) ≤ 8/10^11 :=
  close_row 1981 (p:=r1981Packed) (d:=r1981Den) (b:=599) r1981Bits r1981Scale (by decide) r1981S0N2708
#print axioms r1981
end HopfSpec.MixedReport.FrozenRows.RowBatch
