import Round2uBatch2514P0
import Round2uBatch2514P1
import Round2uBatch2514P2
import Round2uBatch2514P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2514S0N1536 : Budget r2514Packed 2514 r2514Den 0 1536 96 := @join r2514Packed 2514 r2514Den 0 768 768 48 48 r2514Part0 r2514Part1
private theorem r2514S1536N1172 : Budget r2514Packed 2514 r2514Den 1536 1172 6819 := @join r2514Packed 2514 r2514Den 1536 768 404 48 6771 r2514Part2 r2514Part3
private theorem r2514S0N2708 : Budget r2514Packed 2514 r2514Den 0 2708 6915 := @join r2514Packed 2514 r2514Den 0 1536 1172 96 6819 r2514S0N1536 r2514S1536N1172
theorem r2514 : (∑ j : Row, |coeff 2514 j|) ≤ 8/10^11 :=
  close_row 2514 (p:=r2514Packed) (d:=r2514Den) (b:=6915) r2514Bits r2514Scale (by decide) r2514S0N2708
#print axioms r2514
end HopfSpec.MixedReport.FrozenRows.RowBatch
