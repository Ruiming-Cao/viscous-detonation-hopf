import Round2uBatch1920P0
import Round2uBatch1920P1
import Round2uBatch1920P2
import Round2uBatch1920P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1920S0N1536 : Budget r1920Packed 1920 r1920Den 0 1536 96 := @join r1920Packed 1920 r1920Den 0 768 768 48 48 r1920Part0 r1920Part1
private theorem r1920S1536N1172 : Budget r1920Packed 1920 r1920Den 1536 1172 299 := @join r1920Packed 1920 r1920Den 1536 768 404 274 25 r1920Part2 r1920Part3
private theorem r1920S0N2708 : Budget r1920Packed 1920 r1920Den 0 2708 395 := @join r1920Packed 1920 r1920Den 0 1536 1172 96 299 r1920S0N1536 r1920S1536N1172
theorem r1920 : (∑ j : Row, |coeff 1920 j|) ≤ 8/10^11 :=
  close_row 1920 (p:=r1920Packed) (d:=r1920Den) (b:=395) r1920Bits r1920Scale (by decide) r1920S0N2708
#print axioms r1920
end HopfSpec.MixedReport.FrozenRows.RowBatch
