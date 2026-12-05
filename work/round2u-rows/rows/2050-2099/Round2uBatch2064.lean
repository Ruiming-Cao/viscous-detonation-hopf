import Round2uBatch2064P0
import Round2uBatch2064P1
import Round2uBatch2064P2
import Round2uBatch2064P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2064S0N1536 : Budget r2064Packed 2064 r2064Den 0 1536 96 := @join r2064Packed 2064 r2064Den 0 768 768 48 48 r2064Part0 r2064Part1
private theorem r2064S1536N1172 : Budget r2064Packed 2064 r2064Den 1536 1172 182 := @join r2064Packed 2064 r2064Den 1536 768 404 157 25 r2064Part2 r2064Part3
private theorem r2064S0N2708 : Budget r2064Packed 2064 r2064Den 0 2708 278 := @join r2064Packed 2064 r2064Den 0 1536 1172 96 182 r2064S0N1536 r2064S1536N1172
theorem r2064 : (∑ j : Row, |coeff 2064 j|) ≤ 8/10^11 :=
  close_row 2064 (p:=r2064Packed) (d:=r2064Den) (b:=278) r2064Bits r2064Scale (by decide) r2064S0N2708
#print axioms r2064
end HopfSpec.MixedReport.FrozenRows.RowBatch
