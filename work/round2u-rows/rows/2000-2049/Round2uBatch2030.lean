import Round2uBatch2030P0
import Round2uBatch2030P1
import Round2uBatch2030P2
import Round2uBatch2030P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2030S0N1536 : Budget r2030Packed 2030 r2030Den 0 1536 96 := @join r2030Packed 2030 r2030Den 0 768 768 48 48 r2030Part0 r2030Part1
private theorem r2030S1536N1172 : Budget r2030Packed 2030 r2030Den 1536 1172 609 := @join r2030Packed 2030 r2030Den 1536 768 404 582 27 r2030Part2 r2030Part3
private theorem r2030S0N2708 : Budget r2030Packed 2030 r2030Den 0 2708 705 := @join r2030Packed 2030 r2030Den 0 1536 1172 96 609 r2030S0N1536 r2030S1536N1172
theorem r2030 : (∑ j : Row, |coeff 2030 j|) ≤ 8/10^11 :=
  close_row 2030 (p:=r2030Packed) (d:=r2030Den) (b:=705) r2030Bits r2030Scale (by decide) r2030S0N2708
#print axioms r2030
end HopfSpec.MixedReport.FrozenRows.RowBatch
