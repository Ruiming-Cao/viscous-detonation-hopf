import Round2uBatch2296P0
import Round2uBatch2296P1
import Round2uBatch2296P2
import Round2uBatch2296P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2296S0N1536 : Budget r2296Packed 2296 r2296Den 0 1536 96 := @join r2296Packed 2296 r2296Den 0 768 768 48 48 r2296Part0 r2296Part1
private theorem r2296S1536N1172 : Budget r2296Packed 2296 r2296Den 1536 1172 131 := @join r2296Packed 2296 r2296Den 1536 768 404 58 73 r2296Part2 r2296Part3
private theorem r2296S0N2708 : Budget r2296Packed 2296 r2296Den 0 2708 227 := @join r2296Packed 2296 r2296Den 0 1536 1172 96 131 r2296S0N1536 r2296S1536N1172
theorem r2296 : (∑ j : Row, |coeff 2296 j|) ≤ 8/10^11 :=
  close_row 2296 (p:=r2296Packed) (d:=r2296Den) (b:=227) r2296Bits r2296Scale (by decide) r2296S0N2708
#print axioms r2296
end HopfSpec.MixedReport.FrozenRows.RowBatch
