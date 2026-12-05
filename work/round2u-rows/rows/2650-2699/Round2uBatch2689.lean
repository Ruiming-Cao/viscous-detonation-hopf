import Round2uBatch2689P0
import Round2uBatch2689P1
import Round2uBatch2689P2
import Round2uBatch2689P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2689S0N1536 : Budget r2689Packed 2689 r2689Den 0 1536 96 := @join r2689Packed 2689 r2689Den 0 768 768 48 48 r2689Part0 r2689Part1
private theorem r2689S1536N1172 : Budget r2689Packed 2689 r2689Den 1536 1172 1112 := @join r2689Packed 2689 r2689Den 1536 768 404 48 1064 r2689Part2 r2689Part3
private theorem r2689S0N2708 : Budget r2689Packed 2689 r2689Den 0 2708 1208 := @join r2689Packed 2689 r2689Den 0 1536 1172 96 1112 r2689S0N1536 r2689S1536N1172
theorem r2689 : (∑ j : Row, |coeff 2689 j|) ≤ 8/10^11 :=
  close_row 2689 (p:=r2689Packed) (d:=r2689Den) (b:=1208) r2689Bits r2689Scale (by decide) r2689S0N2708
#print axioms r2689
end HopfSpec.MixedReport.FrozenRows.RowBatch
