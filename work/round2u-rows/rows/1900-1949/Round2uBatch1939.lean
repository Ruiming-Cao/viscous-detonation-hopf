import Round2uBatch1939P0
import Round2uBatch1939P1
import Round2uBatch1939P2
import Round2uBatch1939P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1939S0N1536 : Budget r1939Packed 1939 r1939Den 0 1536 96 := @join r1939Packed 1939 r1939Den 0 768 768 48 48 r1939Part0 r1939Part1
private theorem r1939S1536N1172 : Budget r1939Packed 1939 r1939Den 1536 1172 387 := @join r1939Packed 1939 r1939Den 1536 768 404 362 25 r1939Part2 r1939Part3
private theorem r1939S0N2708 : Budget r1939Packed 1939 r1939Den 0 2708 483 := @join r1939Packed 1939 r1939Den 0 1536 1172 96 387 r1939S0N1536 r1939S1536N1172
theorem r1939 : (∑ j : Row, |coeff 1939 j|) ≤ 8/10^11 :=
  close_row 1939 (p:=r1939Packed) (d:=r1939Den) (b:=483) r1939Bits r1939Scale (by decide) r1939S0N2708
#print axioms r1939
end HopfSpec.MixedReport.FrozenRows.RowBatch
