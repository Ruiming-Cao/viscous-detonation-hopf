import Round2uBatch1744P0
import Round2uBatch1744P1
import Round2uBatch1744P2
import Round2uBatch1744P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1744S0N1536 : Budget r1744Packed 1744 r1744Den 0 1536 96 := @join r1744Packed 1744 r1744Den 0 768 768 48 48 r1744Part0 r1744Part1
private theorem r1744S1536N1172 : Budget r1744Packed 1744 r1744Den 1536 1172 438 := @join r1744Packed 1744 r1744Den 1536 768 404 413 25 r1744Part2 r1744Part3
private theorem r1744S0N2708 : Budget r1744Packed 1744 r1744Den 0 2708 534 := @join r1744Packed 1744 r1744Den 0 1536 1172 96 438 r1744S0N1536 r1744S1536N1172
theorem r1744 : (∑ j : Row, |coeff 1744 j|) ≤ 8/10^11 :=
  close_row 1744 (p:=r1744Packed) (d:=r1744Den) (b:=534) r1744Bits r1744Scale (by decide) r1744S0N2708
#print axioms r1744
end HopfSpec.MixedReport.FrozenRows.RowBatch
