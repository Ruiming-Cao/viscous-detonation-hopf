import Round2uBatch2018P0
import Round2uBatch2018P1
import Round2uBatch2018P2
import Round2uBatch2018P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2018S0N1536 : Budget r2018Packed 2018 r2018Den 0 1536 96 := @join r2018Packed 2018 r2018Den 0 768 768 48 48 r2018Part0 r2018Part1
private theorem r2018S1536N1172 : Budget r2018Packed 2018 r2018Den 1536 1172 721 := @join r2018Packed 2018 r2018Den 1536 768 404 695 26 r2018Part2 r2018Part3
private theorem r2018S0N2708 : Budget r2018Packed 2018 r2018Den 0 2708 817 := @join r2018Packed 2018 r2018Den 0 1536 1172 96 721 r2018S0N1536 r2018S1536N1172
theorem r2018 : (∑ j : Row, |coeff 2018 j|) ≤ 8/10^11 :=
  close_row 2018 (p:=r2018Packed) (d:=r2018Den) (b:=817) r2018Bits r2018Scale (by decide) r2018S0N2708
#print axioms r2018
end HopfSpec.MixedReport.FrozenRows.RowBatch
