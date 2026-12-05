import Round2uBatch1418P0
import Round2uBatch1418P1
import Round2uBatch1418P2
import Round2uBatch1418P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1418S0N1536 : Budget r1418Packed 1418 r1418Den 0 1536 454 := @join r1418Packed 1418 r1418Den 0 768 768 48 406 r1418Part0 r1418Part1
private theorem r1418S1536N1172 : Budget r1418Packed 1418 r1418Den 1536 1172 2411 := @join r1418Packed 1418 r1418Den 1536 768 404 2385 26 r1418Part2 r1418Part3
private theorem r1418S0N2708 : Budget r1418Packed 1418 r1418Den 0 2708 2865 := @join r1418Packed 1418 r1418Den 0 1536 1172 454 2411 r1418S0N1536 r1418S1536N1172
theorem r1418 : (∑ j : Row, |coeff 1418 j|) ≤ 8/10^11 :=
  close_row 1418 (p:=r1418Packed) (d:=r1418Den) (b:=2865) r1418Bits r1418Scale (by decide) r1418S0N2708
#print axioms r1418
end HopfSpec.MixedReport.FrozenRows.RowBatch
