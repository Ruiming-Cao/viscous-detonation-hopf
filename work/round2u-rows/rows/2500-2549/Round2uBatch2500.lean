import Round2uBatch2500P0
import Round2uBatch2500P1
import Round2uBatch2500P2
import Round2uBatch2500P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2500S0N1536 : Budget r2500Packed 2500 r2500Den 0 1536 96 := @join r2500Packed 2500 r2500Den 0 768 768 48 48 r2500Part0 r2500Part1
private theorem r2500S1536N1172 : Budget r2500Packed 2500 r2500Den 1536 1172 1027 := @join r2500Packed 2500 r2500Den 1536 768 404 48 979 r2500Part2 r2500Part3
private theorem r2500S0N2708 : Budget r2500Packed 2500 r2500Den 0 2708 1123 := @join r2500Packed 2500 r2500Den 0 1536 1172 96 1027 r2500S0N1536 r2500S1536N1172
theorem r2500 : (∑ j : Row, |coeff 2500 j|) ≤ 8/10^11 :=
  close_row 2500 (p:=r2500Packed) (d:=r2500Den) (b:=1123) r2500Bits r2500Scale (by decide) r2500S0N2708
#print axioms r2500
end HopfSpec.MixedReport.FrozenRows.RowBatch
