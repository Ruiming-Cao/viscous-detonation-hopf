import Round2uBatch1553P0
import Round2uBatch1553P1
import Round2uBatch1553P2
import Round2uBatch1553P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1553S0N1536 : Budget r1553Packed 1553 r1553Den 0 1536 96 := @join r1553Packed 1553 r1553Den 0 768 768 48 48 r1553Part0 r1553Part1
private theorem r1553S1536N1172 : Budget r1553Packed 1553 r1553Den 1536 1172 1383 := @join r1553Packed 1553 r1553Den 1536 768 404 1358 25 r1553Part2 r1553Part3
private theorem r1553S0N2708 : Budget r1553Packed 1553 r1553Den 0 2708 1479 := @join r1553Packed 1553 r1553Den 0 1536 1172 96 1383 r1553S0N1536 r1553S1536N1172
theorem r1553 : (∑ j : Row, |coeff 1553 j|) ≤ 8/10^11 :=
  close_row 1553 (p:=r1553Packed) (d:=r1553Den) (b:=1479) r1553Bits r1553Scale (by decide) r1553S0N2708
#print axioms r1553
end HopfSpec.MixedReport.FrozenRows.RowBatch
