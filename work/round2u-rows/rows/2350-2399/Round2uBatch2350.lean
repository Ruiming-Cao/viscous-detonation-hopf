import Round2uBatch2350P0
import Round2uBatch2350P1
import Round2uBatch2350P2
import Round2uBatch2350P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2350S0N1536 : Budget r2350Packed 2350 r2350Den 0 1536 96 := @join r2350Packed 2350 r2350Den 0 768 768 48 48 r2350Part0 r2350Part1
private theorem r2350S1536N1172 : Budget r2350Packed 2350 r2350Den 1536 1172 800 := @join r2350Packed 2350 r2350Den 1536 768 404 48 752 r2350Part2 r2350Part3
private theorem r2350S0N2708 : Budget r2350Packed 2350 r2350Den 0 2708 896 := @join r2350Packed 2350 r2350Den 0 1536 1172 96 800 r2350S0N1536 r2350S1536N1172
theorem r2350 : (∑ j : Row, |coeff 2350 j|) ≤ 8/10^11 :=
  close_row 2350 (p:=r2350Packed) (d:=r2350Den) (b:=896) r2350Bits r2350Scale (by decide) r2350S0N2708
#print axioms r2350
end HopfSpec.MixedReport.FrozenRows.RowBatch
