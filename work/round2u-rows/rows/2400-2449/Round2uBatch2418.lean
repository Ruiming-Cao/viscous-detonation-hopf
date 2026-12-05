import Round2uBatch2418P0
import Round2uBatch2418P1
import Round2uBatch2418P2
import Round2uBatch2418P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2418S0N1536 : Budget r2418Packed 2418 r2418Den 0 1536 96 := @join r2418Packed 2418 r2418Den 0 768 768 48 48 r2418Part0 r2418Part1
private theorem r2418S1536N1172 : Budget r2418Packed 2418 r2418Den 1536 1172 2458 := @join r2418Packed 2418 r2418Den 1536 768 404 48 2410 r2418Part2 r2418Part3
private theorem r2418S0N2708 : Budget r2418Packed 2418 r2418Den 0 2708 2554 := @join r2418Packed 2418 r2418Den 0 1536 1172 96 2458 r2418S0N1536 r2418S1536N1172
theorem r2418 : (∑ j : Row, |coeff 2418 j|) ≤ 8/10^11 :=
  close_row 2418 (p:=r2418Packed) (d:=r2418Den) (b:=2554) r2418Bits r2418Scale (by decide) r2418S0N2708
#print axioms r2418
end HopfSpec.MixedReport.FrozenRows.RowBatch
