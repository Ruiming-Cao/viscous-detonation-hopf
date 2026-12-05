import Round2uBatch2100P0
import Round2uBatch2100P1
import Round2uBatch2100P2
import Round2uBatch2100P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2100S0N1536 : Budget r2100Packed 2100 r2100Den 0 1536 96 := @join r2100Packed 2100 r2100Den 0 768 768 48 48 r2100Part0 r2100Part1
private theorem r2100S1536N1172 : Budget r2100Packed 2100 r2100Den 1536 1172 171 := @join r2100Packed 2100 r2100Den 1536 768 404 146 25 r2100Part2 r2100Part3
private theorem r2100S0N2708 : Budget r2100Packed 2100 r2100Den 0 2708 267 := @join r2100Packed 2100 r2100Den 0 1536 1172 96 171 r2100S0N1536 r2100S1536N1172
theorem r2100 : (∑ j : Row, |coeff 2100 j|) ≤ 8/10^11 :=
  close_row 2100 (p:=r2100Packed) (d:=r2100Den) (b:=267) r2100Bits r2100Scale (by decide) r2100S0N2708
#print axioms r2100
end HopfSpec.MixedReport.FrozenRows.RowBatch
