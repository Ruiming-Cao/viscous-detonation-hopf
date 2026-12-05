import Round2uBatch1514P0
import Round2uBatch1514P1
import Round2uBatch1514P2
import Round2uBatch1514P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1514S0N1536 : Budget r1514Packed 1514 r1514Den 0 1536 189 := @join r1514Packed 1514 r1514Den 0 768 768 48 141 r1514Part0 r1514Part1
private theorem r1514S1536N1172 : Budget r1514Packed 1514 r1514Den 1536 1172 2384 := @join r1514Packed 1514 r1514Den 1536 768 404 2359 25 r1514Part2 r1514Part3
private theorem r1514S0N2708 : Budget r1514Packed 1514 r1514Den 0 2708 2573 := @join r1514Packed 1514 r1514Den 0 1536 1172 189 2384 r1514S0N1536 r1514S1536N1172
theorem r1514 : (∑ j : Row, |coeff 1514 j|) ≤ 8/10^11 :=
  close_row 1514 (p:=r1514Packed) (d:=r1514Den) (b:=2573) r1514Bits r1514Scale (by decide) r1514S0N2708
#print axioms r1514
end HopfSpec.MixedReport.FrozenRows.RowBatch
