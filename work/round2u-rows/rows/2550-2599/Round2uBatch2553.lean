import Round2uBatch2553P0
import Round2uBatch2553P1
import Round2uBatch2553P2
import Round2uBatch2553P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2553S0N1536 : Budget r2553Packed 2553 r2553Den 0 1536 96 := @join r2553Packed 2553 r2553Den 0 768 768 48 48 r2553Part0 r2553Part1
private theorem r2553S1536N1172 : Budget r2553Packed 2553 r2553Den 1536 1172 3119 := @join r2553Packed 2553 r2553Den 1536 768 404 48 3071 r2553Part2 r2553Part3
private theorem r2553S0N2708 : Budget r2553Packed 2553 r2553Den 0 2708 3215 := @join r2553Packed 2553 r2553Den 0 1536 1172 96 3119 r2553S0N1536 r2553S1536N1172
theorem r2553 : (∑ j : Row, |coeff 2553 j|) ≤ 8/10^11 :=
  close_row 2553 (p:=r2553Packed) (d:=r2553Den) (b:=3215) r2553Bits r2553Scale (by decide) r2553S0N2708
#print axioms r2553
end HopfSpec.MixedReport.FrozenRows.RowBatch
