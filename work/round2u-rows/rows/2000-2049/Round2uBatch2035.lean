import Round2uBatch2035P0
import Round2uBatch2035P1
import Round2uBatch2035P2
import Round2uBatch2035P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2035S0N1536 : Budget r2035Packed 2035 r2035Den 0 1536 96 := @join r2035Packed 2035 r2035Den 0 768 768 48 48 r2035Part0 r2035Part1
private theorem r2035S1536N1172 : Budget r2035Packed 2035 r2035Den 1536 1172 328 := @join r2035Packed 2035 r2035Den 1536 768 404 303 25 r2035Part2 r2035Part3
private theorem r2035S0N2708 : Budget r2035Packed 2035 r2035Den 0 2708 424 := @join r2035Packed 2035 r2035Den 0 1536 1172 96 328 r2035S0N1536 r2035S1536N1172
theorem r2035 : (∑ j : Row, |coeff 2035 j|) ≤ 8/10^11 :=
  close_row 2035 (p:=r2035Packed) (d:=r2035Den) (b:=424) r2035Bits r2035Scale (by decide) r2035S0N2708
#print axioms r2035
end HopfSpec.MixedReport.FrozenRows.RowBatch
