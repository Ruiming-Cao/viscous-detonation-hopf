import Round2uBatch2481P0
import Round2uBatch2481P1
import Round2uBatch2481P2
import Round2uBatch2481P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2481S0N1536 : Budget r2481Packed 2481 r2481Den 0 1536 96 := @join r2481Packed 2481 r2481Den 0 768 768 48 48 r2481Part0 r2481Part1
private theorem r2481S1536N1172 : Budget r2481Packed 2481 r2481Den 1536 1172 3813 := @join r2481Packed 2481 r2481Den 1536 768 404 48 3765 r2481Part2 r2481Part3
private theorem r2481S0N2708 : Budget r2481Packed 2481 r2481Den 0 2708 3909 := @join r2481Packed 2481 r2481Den 0 1536 1172 96 3813 r2481S0N1536 r2481S1536N1172
theorem r2481 : (∑ j : Row, |coeff 2481 j|) ≤ 8/10^11 :=
  close_row 2481 (p:=r2481Packed) (d:=r2481Den) (b:=3909) r2481Bits r2481Scale (by decide) r2481S0N2708
#print axioms r2481
end HopfSpec.MixedReport.FrozenRows.RowBatch
