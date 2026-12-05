import Round2uBatch2000P0
import Round2uBatch2000P1
import Round2uBatch2000P2
import Round2uBatch2000P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2000S0N1536 : Budget r2000Packed 2000 r2000Den 0 1536 96 := @join r2000Packed 2000 r2000Den 0 768 768 48 48 r2000Part0 r2000Part1
private theorem r2000S1536N1172 : Budget r2000Packed 2000 r2000Den 1536 1172 242 := @join r2000Packed 2000 r2000Den 1536 768 404 217 25 r2000Part2 r2000Part3
private theorem r2000S0N2708 : Budget r2000Packed 2000 r2000Den 0 2708 338 := @join r2000Packed 2000 r2000Den 0 1536 1172 96 242 r2000S0N1536 r2000S1536N1172
theorem r2000 : (∑ j : Row, |coeff 2000 j|) ≤ 8/10^11 :=
  close_row 2000 (p:=r2000Packed) (d:=r2000Den) (b:=338) r2000Bits r2000Scale (by decide) r2000S0N2708
#print axioms r2000
end HopfSpec.MixedReport.FrozenRows.RowBatch
