import Round2uBatch2395P0
import Round2uBatch2395P1
import Round2uBatch2395P2
import Round2uBatch2395P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2395S0N1536 : Budget r2395Packed 2395 r2395Den 0 1536 96 := @join r2395Packed 2395 r2395Den 0 768 768 48 48 r2395Part0 r2395Part1
private theorem r2395S1536N1172 : Budget r2395Packed 2395 r2395Den 1536 1172 644 := @join r2395Packed 2395 r2395Den 1536 768 404 48 596 r2395Part2 r2395Part3
private theorem r2395S0N2708 : Budget r2395Packed 2395 r2395Den 0 2708 740 := @join r2395Packed 2395 r2395Den 0 1536 1172 96 644 r2395S0N1536 r2395S1536N1172
theorem r2395 : (∑ j : Row, |coeff 2395 j|) ≤ 8/10^11 :=
  close_row 2395 (p:=r2395Packed) (d:=r2395Den) (b:=740) r2395Bits r2395Scale (by decide) r2395S0N2708
#print axioms r2395
end HopfSpec.MixedReport.FrozenRows.RowBatch
