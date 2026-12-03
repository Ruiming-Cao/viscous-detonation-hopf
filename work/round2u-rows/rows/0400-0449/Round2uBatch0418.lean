import Round2uBatch0418P0
import Round2uBatch0418P1
import Round2uBatch0418P2
import Round2uBatch0418P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0418S0N1536 : Budget r0418Packed 418 r0418Den 0 1536 3342 := @join r0418Packed 418 r0418Den 0 768 768 1103 2239 r0418Part0 r0418Part1
private theorem r0418S1536N1172 : Budget r0418Packed 418 r0418Den 1536 1172 2227 := @join r0418Packed 418 r0418Den 1536 768 404 2201 26 r0418Part2 r0418Part3
private theorem r0418S0N2708 : Budget r0418Packed 418 r0418Den 0 2708 5569 := @join r0418Packed 418 r0418Den 0 1536 1172 3342 2227 r0418S0N1536 r0418S1536N1172
theorem r0418 : (∑ j : Row, |coeff 418 j|) ≤ 8/10^11 :=
  close_row 418 (p:=r0418Packed) (d:=r0418Den) (b:=5569) r0418Bits r0418Scale (by decide) r0418S0N2708
#print axioms r0418
end HopfSpec.MixedReport.FrozenRows.RowBatch
