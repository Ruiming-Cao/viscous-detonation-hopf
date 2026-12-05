import Round2uBatch2425P0
import Round2uBatch2425P1
import Round2uBatch2425P2
import Round2uBatch2425P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2425S0N1536 : Budget r2425Packed 2425 r2425Den 0 1536 96 := @join r2425Packed 2425 r2425Den 0 768 768 48 48 r2425Part0 r2425Part1
private theorem r2425S1536N1172 : Budget r2425Packed 2425 r2425Den 1536 1172 1806 := @join r2425Packed 2425 r2425Den 1536 768 404 48 1758 r2425Part2 r2425Part3
private theorem r2425S0N2708 : Budget r2425Packed 2425 r2425Den 0 2708 1902 := @join r2425Packed 2425 r2425Den 0 1536 1172 96 1806 r2425S0N1536 r2425S1536N1172
theorem r2425 : (∑ j : Row, |coeff 2425 j|) ≤ 8/10^11 :=
  close_row 2425 (p:=r2425Packed) (d:=r2425Den) (b:=1902) r2425Bits r2425Scale (by decide) r2425S0N2708
#print axioms r2425
end HopfSpec.MixedReport.FrozenRows.RowBatch
