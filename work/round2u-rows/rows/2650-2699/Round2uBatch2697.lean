import Round2uBatch2697P0
import Round2uBatch2697P1
import Round2uBatch2697P2
import Round2uBatch2697P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2697S0N1536 : Budget r2697Packed 2697 r2697Den 0 1536 96 := @join r2697Packed 2697 r2697Den 0 768 768 48 48 r2697Part0 r2697Part1
private theorem r2697S1536N1172 : Budget r2697Packed 2697 r2697Den 1536 1172 76 := @join r2697Packed 2697 r2697Den 1536 768 404 48 28 r2697Part2 r2697Part3
private theorem r2697S0N2708 : Budget r2697Packed 2697 r2697Den 0 2708 172 := @join r2697Packed 2697 r2697Den 0 1536 1172 96 76 r2697S0N1536 r2697S1536N1172
theorem r2697 : (∑ j : Row, |coeff 2697 j|) ≤ 8/10^11 :=
  close_row 2697 (p:=r2697Packed) (d:=r2697Den) (b:=172) r2697Bits r2697Scale (by decide) r2697S0N2708
#print axioms r2697
end HopfSpec.MixedReport.FrozenRows.RowBatch
