import Round2uBatch2436P0
import Round2uBatch2436P1
import Round2uBatch2436P2
import Round2uBatch2436P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2436S0N1536 : Budget r2436Packed 2436 r2436Den 0 1536 96 := @join r2436Packed 2436 r2436Den 0 768 768 48 48 r2436Part0 r2436Part1
private theorem r2436S1536N1172 : Budget r2436Packed 2436 r2436Den 1536 1172 874 := @join r2436Packed 2436 r2436Den 1536 768 404 48 826 r2436Part2 r2436Part3
private theorem r2436S0N2708 : Budget r2436Packed 2436 r2436Den 0 2708 970 := @join r2436Packed 2436 r2436Den 0 1536 1172 96 874 r2436S0N1536 r2436S1536N1172
theorem r2436 : (∑ j : Row, |coeff 2436 j|) ≤ 8/10^11 :=
  close_row 2436 (p:=r2436Packed) (d:=r2436Den) (b:=970) r2436Bits r2436Scale (by decide) r2436S0N2708
#print axioms r2436
end HopfSpec.MixedReport.FrozenRows.RowBatch
