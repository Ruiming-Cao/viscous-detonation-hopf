import Round2uBatch2700P0
import Round2uBatch2700P1
import Round2uBatch2700P2
import Round2uBatch2700P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2700S0N1536 : Budget r2700Packed 2700 r2700Den 0 1536 96 := @join r2700Packed 2700 r2700Den 0 768 768 48 48 r2700Part0 r2700Part1
private theorem r2700S1536N1172 : Budget r2700Packed 2700 r2700Den 1536 1172 73 := @join r2700Packed 2700 r2700Den 1536 768 404 48 25 r2700Part2 r2700Part3
private theorem r2700S0N2708 : Budget r2700Packed 2700 r2700Den 0 2708 169 := @join r2700Packed 2700 r2700Den 0 1536 1172 96 73 r2700S0N1536 r2700S1536N1172
theorem r2700 : (∑ j : Row, |coeff 2700 j|) ≤ 8/10^11 :=
  close_row 2700 (p:=r2700Packed) (d:=r2700Den) (b:=169) r2700Bits r2700Scale (by decide) r2700S0N2708
#print axioms r2700
end HopfSpec.MixedReport.FrozenRows.RowBatch
