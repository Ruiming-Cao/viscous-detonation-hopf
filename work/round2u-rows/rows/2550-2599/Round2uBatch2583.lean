import Round2uBatch2583P0
import Round2uBatch2583P1
import Round2uBatch2583P2
import Round2uBatch2583P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2583S0N1536 : Budget r2583Packed 2583 r2583Den 0 1536 96 := @join r2583Packed 2583 r2583Den 0 768 768 48 48 r2583Part0 r2583Part1
private theorem r2583S1536N1172 : Budget r2583Packed 2583 r2583Den 1536 1172 605 := @join r2583Packed 2583 r2583Den 1536 768 404 48 557 r2583Part2 r2583Part3
private theorem r2583S0N2708 : Budget r2583Packed 2583 r2583Den 0 2708 701 := @join r2583Packed 2583 r2583Den 0 1536 1172 96 605 r2583S0N1536 r2583S1536N1172
theorem r2583 : (∑ j : Row, |coeff 2583 j|) ≤ 8/10^11 :=
  close_row 2583 (p:=r2583Packed) (d:=r2583Den) (b:=701) r2583Bits r2583Scale (by decide) r2583S0N2708
#print axioms r2583
end HopfSpec.MixedReport.FrozenRows.RowBatch
