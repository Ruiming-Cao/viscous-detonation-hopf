import Round2uBatch1287P0
import Round2uBatch1287P1
import Round2uBatch1287P2
import Round2uBatch1287P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1287S0N1536 : Budget r1287Packed 1287 r1287Den 0 1536 368 := @join r1287Packed 1287 r1287Den 0 768 768 48 320 r1287Part0 r1287Part1
private theorem r1287S1536N1172 : Budget r1287Packed 1287 r1287Den 1536 1172 794 := @join r1287Packed 1287 r1287Den 1536 768 404 769 25 r1287Part2 r1287Part3
private theorem r1287S0N2708 : Budget r1287Packed 1287 r1287Den 0 2708 1162 := @join r1287Packed 1287 r1287Den 0 1536 1172 368 794 r1287S0N1536 r1287S1536N1172
theorem r1287 : (∑ j : Row, |coeff 1287 j|) ≤ 8/10^11 :=
  close_row 1287 (p:=r1287Packed) (d:=r1287Den) (b:=1162) r1287Bits r1287Scale (by decide) r1287S0N2708
#print axioms r1287
end HopfSpec.MixedReport.FrozenRows.RowBatch
