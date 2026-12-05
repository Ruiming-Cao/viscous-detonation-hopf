import Round2uBatch2227P0
import Round2uBatch2227P1
import Round2uBatch2227P2
import Round2uBatch2227P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2227S0N1536 : Budget r2227Packed 2227 r2227Den 0 1536 96 := @join r2227Packed 2227 r2227Den 0 768 768 48 48 r2227Part0 r2227Part1
private theorem r2227S1536N1172 : Budget r2227Packed 2227 r2227Den 1536 1172 135 := @join r2227Packed 2227 r2227Den 1536 768 404 107 28 r2227Part2 r2227Part3
private theorem r2227S0N2708 : Budget r2227Packed 2227 r2227Den 0 2708 231 := @join r2227Packed 2227 r2227Den 0 1536 1172 96 135 r2227S0N1536 r2227S1536N1172
theorem r2227 : (∑ j : Row, |coeff 2227 j|) ≤ 8/10^11 :=
  close_row 2227 (p:=r2227Packed) (d:=r2227Den) (b:=231) r2227Bits r2227Scale (by decide) r2227S0N2708
#print axioms r2227
end HopfSpec.MixedReport.FrozenRows.RowBatch
