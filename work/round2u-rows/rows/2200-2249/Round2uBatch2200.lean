import Round2uBatch2200P0
import Round2uBatch2200P1
import Round2uBatch2200P2
import Round2uBatch2200P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2200S0N1536 : Budget r2200Packed 2200 r2200Den 0 1536 96 := @join r2200Packed 2200 r2200Den 0 768 768 48 48 r2200Part0 r2200Part1
private theorem r2200S1536N1172 : Budget r2200Packed 2200 r2200Den 1536 1172 104 := @join r2200Packed 2200 r2200Den 1536 768 404 79 25 r2200Part2 r2200Part3
private theorem r2200S0N2708 : Budget r2200Packed 2200 r2200Den 0 2708 200 := @join r2200Packed 2200 r2200Den 0 1536 1172 96 104 r2200S0N1536 r2200S1536N1172
theorem r2200 : (∑ j : Row, |coeff 2200 j|) ≤ 8/10^11 :=
  close_row 2200 (p:=r2200Packed) (d:=r2200Den) (b:=200) r2200Bits r2200Scale (by decide) r2200S0N2708
#print axioms r2200
end HopfSpec.MixedReport.FrozenRows.RowBatch
