import Round2uBatch2444P0
import Round2uBatch2444P1
import Round2uBatch2444P2
import Round2uBatch2444P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2444S0N1536 : Budget r2444Packed 2444 r2444Den 0 1536 96 := @join r2444Packed 2444 r2444Den 0 768 768 48 48 r2444Part0 r2444Part1
private theorem r2444S1536N1172 : Budget r2444Packed 2444 r2444Den 1536 1172 920 := @join r2444Packed 2444 r2444Den 1536 768 404 48 872 r2444Part2 r2444Part3
private theorem r2444S0N2708 : Budget r2444Packed 2444 r2444Den 0 2708 1016 := @join r2444Packed 2444 r2444Den 0 1536 1172 96 920 r2444S0N1536 r2444S1536N1172
theorem r2444 : (∑ j : Row, |coeff 2444 j|) ≤ 8/10^11 :=
  close_row 2444 (p:=r2444Packed) (d:=r2444Den) (b:=1016) r2444Bits r2444Scale (by decide) r2444S0N2708
#print axioms r2444
end HopfSpec.MixedReport.FrozenRows.RowBatch
