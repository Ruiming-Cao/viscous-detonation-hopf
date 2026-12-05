import Round2uBatch1084P0
import Round2uBatch1084P1
import Round2uBatch1084P2
import Round2uBatch1084P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1084S0N1536 : Budget r1084Packed 1084 r1084Den 0 1536 436 := @join r1084Packed 1084 r1084Den 0 768 768 48 388 r1084Part0 r1084Part1
private theorem r1084S1536N1172 : Budget r1084Packed 1084 r1084Den 1536 1172 624 := @join r1084Packed 1084 r1084Den 1536 768 404 599 25 r1084Part2 r1084Part3
private theorem r1084S0N2708 : Budget r1084Packed 1084 r1084Den 0 2708 1060 := @join r1084Packed 1084 r1084Den 0 1536 1172 436 624 r1084S0N1536 r1084S1536N1172
theorem r1084 : (∑ j : Row, |coeff 1084 j|) ≤ 8/10^11 :=
  close_row 1084 (p:=r1084Packed) (d:=r1084Den) (b:=1060) r1084Bits r1084Scale (by decide) r1084S0N2708
#print axioms r1084
end HopfSpec.MixedReport.FrozenRows.RowBatch
