import Round2uBatch2353P0
import Round2uBatch2353P1
import Round2uBatch2353P2
import Round2uBatch2353P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2353S0N1536 : Budget r2353Packed 2353 r2353Den 0 1536 96 := @join r2353Packed 2353 r2353Den 0 768 768 48 48 r2353Part0 r2353Part1
private theorem r2353S1536N1172 : Budget r2353Packed 2353 r2353Den 1536 1172 451 := @join r2353Packed 2353 r2353Den 1536 768 404 48 403 r2353Part2 r2353Part3
private theorem r2353S0N2708 : Budget r2353Packed 2353 r2353Den 0 2708 547 := @join r2353Packed 2353 r2353Den 0 1536 1172 96 451 r2353S0N1536 r2353S1536N1172
theorem r2353 : (∑ j : Row, |coeff 2353 j|) ≤ 8/10^11 :=
  close_row 2353 (p:=r2353Packed) (d:=r2353Den) (b:=547) r2353Bits r2353Scale (by decide) r2353S0N2708
#print axioms r2353
end HopfSpec.MixedReport.FrozenRows.RowBatch
