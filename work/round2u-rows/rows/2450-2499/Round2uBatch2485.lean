import Round2uBatch2485P0
import Round2uBatch2485P1
import Round2uBatch2485P2
import Round2uBatch2485P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2485S0N1536 : Budget r2485Packed 2485 r2485Den 0 1536 96 := @join r2485Packed 2485 r2485Den 0 768 768 48 48 r2485Part0 r2485Part1
private theorem r2485S1536N1172 : Budget r2485Packed 2485 r2485Den 1536 1172 3570 := @join r2485Packed 2485 r2485Den 1536 768 404 48 3522 r2485Part2 r2485Part3
private theorem r2485S0N2708 : Budget r2485Packed 2485 r2485Den 0 2708 3666 := @join r2485Packed 2485 r2485Den 0 1536 1172 96 3570 r2485S0N1536 r2485S1536N1172
theorem r2485 : (∑ j : Row, |coeff 2485 j|) ≤ 8/10^11 :=
  close_row 2485 (p:=r2485Packed) (d:=r2485Den) (b:=3666) r2485Bits r2485Scale (by decide) r2485S0N2708
#print axioms r2485
end HopfSpec.MixedReport.FrozenRows.RowBatch
