import Round2uBatch1997P0
import Round2uBatch1997P1
import Round2uBatch1997P2
import Round2uBatch1997P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1997S0N1536 : Budget r1997Packed 1997 r1997Den 0 1536 96 := @join r1997Packed 1997 r1997Den 0 768 768 48 48 r1997Part0 r1997Part1
private theorem r1997S1536N1172 : Budget r1997Packed 1997 r1997Den 1536 1172 438 := @join r1997Packed 1997 r1997Den 1536 768 404 413 25 r1997Part2 r1997Part3
private theorem r1997S0N2708 : Budget r1997Packed 1997 r1997Den 0 2708 534 := @join r1997Packed 1997 r1997Den 0 1536 1172 96 438 r1997S0N1536 r1997S1536N1172
theorem r1997 : (∑ j : Row, |coeff 1997 j|) ≤ 8/10^11 :=
  close_row 1997 (p:=r1997Packed) (d:=r1997Den) (b:=534) r1997Bits r1997Scale (by decide) r1997S0N2708
#print axioms r1997
end HopfSpec.MixedReport.FrozenRows.RowBatch
