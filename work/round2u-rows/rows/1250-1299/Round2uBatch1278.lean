import Round2uBatch1278P0
import Round2uBatch1278P1
import Round2uBatch1278P2
import Round2uBatch1278P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1278S0N1536 : Budget r1278Packed 1278 r1278Den 0 1536 962 := @join r1278Packed 1278 r1278Den 0 768 768 48 914 r1278Part0 r1278Part1
private theorem r1278S1536N1172 : Budget r1278Packed 1278 r1278Den 1536 1172 2252 := @join r1278Packed 1278 r1278Den 1536 768 404 2227 25 r1278Part2 r1278Part3
private theorem r1278S0N2708 : Budget r1278Packed 1278 r1278Den 0 2708 3214 := @join r1278Packed 1278 r1278Den 0 1536 1172 962 2252 r1278S0N1536 r1278S1536N1172
theorem r1278 : (∑ j : Row, |coeff 1278 j|) ≤ 8/10^11 :=
  close_row 1278 (p:=r1278Packed) (d:=r1278Den) (b:=3214) r1278Bits r1278Scale (by decide) r1278S0N2708
#print axioms r1278
end HopfSpec.MixedReport.FrozenRows.RowBatch
