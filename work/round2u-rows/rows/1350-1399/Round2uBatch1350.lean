import Round2uBatch1350P0
import Round2uBatch1350P1
import Round2uBatch1350P2
import Round2uBatch1350P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1350S0N1536 : Budget r1350Packed 1350 r1350Den 0 1536 703 := @join r1350Packed 1350 r1350Den 0 768 768 48 655 r1350Part0 r1350Part1
private theorem r1350S1536N1172 : Budget r1350Packed 1350 r1350Den 1536 1172 2257 := @join r1350Packed 1350 r1350Den 1536 768 404 2232 25 r1350Part2 r1350Part3
private theorem r1350S0N2708 : Budget r1350Packed 1350 r1350Den 0 2708 2960 := @join r1350Packed 1350 r1350Den 0 1536 1172 703 2257 r1350S0N1536 r1350S1536N1172
theorem r1350 : (∑ j : Row, |coeff 1350 j|) ≤ 8/10^11 :=
  close_row 1350 (p:=r1350Packed) (d:=r1350Den) (b:=2960) r1350Bits r1350Scale (by decide) r1350S0N2708
#print axioms r1350
end HopfSpec.MixedReport.FrozenRows.RowBatch
